import 'dart:async';
import 'dart:convert';

import 'cancel.dart';
import 'contracts.dart';
import 'crypto.dart';
import 'error.dart';
import 'payloads.dart';
import 'query_builder_base.dart';
import 'request.dart';
import 'session.dart';
import 'storage.dart';
import 'transport.dart';

const String _loginSelection =
    'success userName displayName sessionKey accessToken refreshToken expiresAt deviceId';

/// Stable application-level user facade (≙ ts-client `DomainClientUser`).
///
/// Holds the in-memory session, performs built-in auth operations, dispatches
/// errors to user/global handlers, and notifies the owning host via
/// `onSessionChanged` so `authState`/`authChanges` stay in sync.
///
/// Every RPC call resolves the *current* session at call time, so a `user`
/// reference captured before login/logout remains valid.
class DomainClientUser {
  DomainClientUser.internal({
    required TkwfStorage storage,
    required String storageKey,
    required bool useSecureLogin,
    required TkwfTransport? externalLoginTransport,
    required this.contracts,
  })  : _storage = storage,
        _storageKey = storageKey,
        _useSecureLogin = useSecureLogin,
        _externalLoginTransport = externalLoginTransport;

  final TkwfStorage _storage;
  final String _storageKey;
  final bool _useSecureLogin;
  final TkwfTransport? _externalLoginTransport;
  final TkwfContracts contracts;

  late TkwfContext _context;
  TkwfHostBridge? _bridge;

  String? _sessionKey;
  String? _userName;
  String? _displayName;
  ExternalSession? _externalSession;
  bool _authExpiredNotified = false;

  final Set<void Function(DomainClientError error)> _globalErrorHandlers = {};

  /// Serialized tail for session mutations: each mutation waits for the
  /// previous one so storage and in-memory session always transition together
  /// (persist-first, then swap memory, then notify). Errors stay with the
  /// individual caller and never poison the chain.
  Future<void> _sessionTail = Future<void>.value();

  /// Single-flight in-progress local clear (logout / auth-expired cleanup) so
  /// concurrent 401s share one storage delete and observe its completion.
  Future<void>? _clearFuture;

  /// Called when the session expired / authentication is required.
  void Function()? onAuthRequired;

  /// Called when login credentials were rejected (`AUTH_FAILED` / `INVALID_CREDENTIALS`).
  void Function()? onAuthFailed;

  /// Called for other server/service errors (not auth-expired/auth-failed).
  void Function(DomainClientError error)? onServiceError;

  // ── Session accessors (synchronous, in-memory only) ──

  String? get sessionKey => _sessionKey;
  String? get currentSessionKey => _sessionKey;
  String? get userName => _userName;
  String? get displayName => _displayName;
  ExternalSession? get externalSession => _externalSession;

  bool get isAuthenticated =>
      (_sessionKey != null && _sessionKey!.isNotEmpty) ||
      _externalSession != null;

  TkwfContext get context => _context;

  String? get _bearerToken => _externalSession?.accessToken;

  /// Internal wiring by [TkwfHost]; not intended for application code.
  void attach({
    required TkwfContext context,
    required TkwfHostBridge bridge,
  }) {
    _context = context;
    _bridge = bridge;
  }

  /// Internal: applies a session restored by host bootstrap.
  void applyRestoredSession(TkwfSession? session) {
    if (session == null) return;
    _sessionKey = session.sessionKey;
    _userName = session.sessionKey != null ? session.userName : null;
    _displayName = session.sessionKey != null ? session.displayName : null;
    _externalSession = session.externalSession;
    _authExpiredNotified = false;
  }

  // ── Auth helpers ──

  Future<void> _applySessionKeyPayload(TkwfLoginPayload payload) {
    final key = payload.sessionKey;
    return _commitSession(
      TkwfSession(
        sessionKey: (key != null && key.isNotEmpty) ? key : null,
        userName: payload.userName,
        displayName: payload.displayName,
      ),
      resetAuthExpiredNotified: true,
    );
  }

  Future<void> _commitSession(
    TkwfSession next, {
    required bool resetAuthExpiredNotified,
  }) {
    return _serialized(() async {
      await _persistSession(next);
      _applySessionFields(next);
      if (resetAuthExpiredNotified) _authExpiredNotified = false;
      _notifySessionChanged();
    });
  }

  Future<T> _serialized<T>(Future<T> Function() action) {
    final run = _sessionTail.then((_) => action());
    _sessionTail =
        run.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    return run;
  }

  Future<void> _persistSession(TkwfSession session) async {
    if (session.isAuthenticated) {
      await _storage.write(_storageKey, jsonEncode(session.toJson()));
    } else {
      await _storage.delete(_storageKey);
    }
  }

  void _applySessionFields(TkwfSession session) {
    _sessionKey = session.sessionKey;
    _userName = session.sessionKey != null ? session.userName : null;
    _displayName = session.sessionKey != null ? session.displayName : null;
    _externalSession = session.externalSession;
  }

  void _notifySessionChanged() {
    _bridge?.onSessionChanged();
  }

  Future<Map<String, dynamic>> _send(TkwfRequest request) =>
      _context.executeRequest(request);

  /// v4.10.185 (C-33): fail-loud timeout validation before pre-cancel / I/O (ADR158).
  Future<void> _validateCallOptionsTimeout(TkwfCallOptions? options) async {
    final timeoutMs = options?.timeoutMs;
    if (timeoutMs != null && timeoutMs <= 0) {
      final err = DomainClientError(
        'timeoutMs must be a positive integer.',
        TkwfErrorCodes.invalidArgument,
      );
      await _dispatchError(err);
      throw err;
    }
  }

  /// v4.10.185 (C-33, R1-C3): derives a child call budget from the compound-call deadline.
  /// Caller cancellation wins over timeout (first-wins, matching transport semantics).
  Future<TkwfCallOptions?> _stepCallOptions(
    TkwfCallOptions? options,
    int? deadline,
    String operation,
  ) async {
    final token = options?.cancelToken;
    if (token != null && token.isCancelled) {
      final err = cancellationError(token);
      await _dispatchError(err);
      throw err;
    }
    if (deadline == null) return options;
    final remaining = deadline - DateTime.now().millisecondsSinceEpoch;
    if (remaining <= 0) {
      final err = DomainClientError(
        '$operation timed out before completing all steps.',
        TkwfErrorCodes.timeout,
      );
      await _dispatchError(err);
      throw err;
    }
    return TkwfCallOptions(
      cancelToken: options?.cancelToken,
      timeoutMs: remaining,
      tenantId: options?.tenantId,
      idempotencyKey: options?.idempotencyKey,
    );
  }

  /// Raw send bypassing `handleError` (used by best-effort logout / silent ping).
  Future<Map<String, dynamic>> _sendRaw(TkwfRequest request) {
    final sessionKey = _sessionKey;
    final bearer = _bearerToken;
    final effective = TkwfRequest(
      field: request.field,
      kind: request.kind,
      variables: request.variables,
      variableTypes: request.variableTypes,
      selection: request.selection,
      sessionKey: request.sessionKey ??
          ((sessionKey != null && sessionKey.isNotEmpty) ? sessionKey : null),
      bearerToken: request.bearerToken ?? bearer,
      callOptions: request.callOptions,
    );
    return _context.transport.execute(effective);
  }

  Map<String, dynamic> _decodeObject(Object? data, String field) {
    if (data is Map) return Map<String, dynamic>.from(data);
    throw DomainClientError(
      'Malformed response for "$field".',
      TkwfErrorCodes.invalidArgument,
    );
  }

  /// Decodes a response payload, normalising decode failures to
  /// `DomainClientError(INVALID_ARGUMENT)` and routing them through
  /// [handleError] before rethrowing.
  Future<T> _runDecode<T>(
    String operation,
    FutureOr<T> Function() action,
  ) async {
    try {
      return await action();
    } on DomainClientError catch (err) {
      await _dispatchError(err);
      rethrow;
    } catch (err) {
      final wrapped = DomainClientError(
        'Invalid "$operation" response: '
        '${err is FormatException ? err.message : err}',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
      await _dispatchError(wrapped);
      throw wrapped;
    }
  }

  /// Runs a local crypto step, normalising crypto errors (invalid challenge
  /// salt/token/iterations) to `DomainClientError(INVALID_ARGUMENT)` and
  /// routing them through [handleError].
  Future<T> _runCrypto<T>(
    String operation,
    FutureOr<T> Function() action,
  ) async {
    try {
      return await action();
    } on DomainClientError catch (err) {
      await _dispatchError(err);
      rethrow;
    } catch (err) {
      final wrapped = DomainClientError(
        'Secure auth computation failed for "$operation": $err',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
      await _dispatchError(wrapped);
      throw wrapped;
    }
  }

  Future<Never> _failInvalidArgument(String operation, String message) async {
    final err = DomainClientError(
      '$operation: $message',
      TkwfErrorCodes.invalidArgument,
    );
    await _dispatchError(err);
    throw err;
  }

  /// Raw escape hatch (`queryRaw`/`mutate`) type guard: null/object variables
  /// (and lists containing them) require an explicit `variableTypes` entry.
  Future<void> _validateRawVariables(
    String operation,
    String field,
    Map<String, dynamic>? variables,
    Map<String, String>? variableTypes,
  ) async {
    if (variables == null) return;
    for (final entry in variables.entries) {
      final explicit = variableTypes?[entry.key]?.trim() ?? '';
      if (explicit.isNotEmpty) continue;
      final value = entry.value;
      final invalid = value == null ||
          value is Map ||
          (value is List && value.any((item) => item == null || item is Map));
      if (invalid) {
        await _failInvalidArgument(
          operation,
          '变量 "${entry.key}" 为 null/对象（或含 null/对象的列表），'
          '无法推断 GraphQL 类型；请显式提供 variableTypes。',
        );
      }
    }
  }

  // ── Login ──

  /// Login — uses [loginSecure] by default (`useSecureLogin=true`) or
  /// [loginByPassword] when explicitly disabled.
  Future<TkwfLoginPayload> loginAs({
    required String userName,
    required String password,
    TkwfCallOptions? options,
    TkwfCryptoApi? crypto,
    int? iterations,
    void Function(String phase)? onProgress,
  }) {
    if (_useSecureLogin) {
      return loginSecure(
        userName,
        password,
        options: options,
        crypto: crypto,
        iterations: iterations,
        onProgress: onProgress,
      );
    }
    return loginByPassword(userName, password, options: options);
  }

  /// Plaintext password login (use only over SSL / when secure login is disabled).
  Future<TkwfLoginPayload> loginByPassword(
    String userName,
    String password, {
    TkwfCallOptions? options,
  }) async {
    final body = await _send(TkwfRequest(
      field: 'loginByPassword',
      kind: TkwfOperationKind.mutation,
      variables: {'userName': userName, 'password': password},
      variableTypes: const {
        'userName': 'String!',
        'password': 'String!',
      },
      selection: _loginSelection,
      callOptions: options,
    ));
    final payload = await _runDecode(
      'loginByPassword',
      () => decodeOperationField<TkwfLoginPayload>(
        body,
        'loginByPassword',
        (data) =>
            TkwfLoginPayload.fromJson(_decodeObject(data, 'loginByPassword')),
      ),
    );
    if (payload.success) {
      await _applySessionKeyPayload(payload);
    }
    return payload;
  }

  /// Login with auth context (`Password` / `SECURE_PASSWORD` / other auth types).
  Future<TkwfLoginPayload> loginByContext(
    String userName,
    String credential, {
    String? loginFrom,
    String? authType,
    String? authInfo,
    String? deviceId,
    TkwfCallOptions? options,
  }) async {
    final input = <String, dynamic>{
      'userName': userName,
      'credential': credential,
      'loginFrom': loginFrom ?? 'PC_WEB',
      'authType': authType ?? 'PASSWORD',
      if (authInfo != null) 'authInfo': authInfo,
      if (deviceId != null) 'deviceId': deviceId,
    };
    final body = await _send(TkwfRequest(
      field: 'loginByContext',
      kind: TkwfOperationKind.mutation,
      variables: {'input': input},
      variableTypes: const {'input': 'LoginContextInput!'},
      selection: _loginSelection,
      callOptions: options,
    ));
    final payload = await _runDecode(
      'loginByContext',
      () => decodeOperationField<TkwfLoginPayload>(
        body,
        'loginByContext',
        (data) =>
            TkwfLoginPayload.fromJson(_decodeObject(data, 'loginByContext')),
      ),
    );
    if (payload.success) {
      await _applySessionKeyPayload(payload);
    }
    return payload;
  }

  /// Challenge-Response secure login: `requestChallenge` → PBKDF2 → HMAC →
  /// `loginByContext(authType: SECURE_PASSWORD)`. The plaintext password never
  /// leaves the device.
  Future<TkwfLoginPayload> loginSecure(
    String userName,
    String password, {
    TkwfCallOptions? options,
    TkwfCryptoApi? crypto,
    int? iterations,
    void Function(String phase)? onProgress,
  }) async {
    await _validateCallOptionsTimeout(options);
    final deadline = options?.timeoutMs == null
        ? null
        : DateTime.now().millisecondsSinceEpoch + options!.timeoutMs!;
    final cryptoImpl = crypto ?? AuthCrypto.instance;

    final challengeOptions =
        await _stepCallOptions(options, deadline, 'loginSecure');
    onProgress?.call('hashing');
    final challengeBody = await _send(TkwfRequest(
      field: 'requestChallenge',
      kind: TkwfOperationKind.query,
      variables: {'userName': userName},
      variableTypes: const {'userName': 'String!'},
      selection: 'challengeToken salt iterations',
      callOptions: challengeOptions,
    ));
    final challenge = await _runDecode(
      'requestChallenge',
      () => decodeOperationField<TkwfChallengeResponse>(
        challengeBody,
        'requestChallenge',
        (data) => TkwfChallengeResponse.fromJson(
            _decodeObject(data, 'requestChallenge')),
      ),
    );
    final iters = iterations ?? challenge.iterations;
    await _stepCallOptions(options, deadline, 'loginSecure');
    final clientHash = await _runCrypto(
      'loginSecure',
      () => cryptoImpl.pbkdf2(password, challenge.salt, iters),
    );

    await _stepCallOptions(options, deadline, 'loginSecure');
    onProgress?.call('signing');
    final response = await _runCrypto(
      'loginSecure',
      () => cryptoImpl.hmac(clientHash, challenge.challengeToken),
    );

    final submitOptions =
        await _stepCallOptions(options, deadline, 'loginSecure');
    onProgress?.call('submitting');
    return loginByContext(
      userName,
      response,
      authType: 'SECURE_PASSWORD',
      authInfo: challenge.challengeToken,
      options: submitOptions,
    );
  }

  /// Secure registration: random salt → PBKDF2 → submit `clientHash` + `salt`.
  Future<TkwfRegisterResult> registerSecure(
    String userName,
    String password, {
    TkwfCallOptions? options,
    TkwfCryptoApi? crypto,
    int? iterations,
  }) async {
    await _validateCallOptionsTimeout(options);
    final deadline = options?.timeoutMs == null
        ? null
        : DateTime.now().millisecondsSinceEpoch + options!.timeoutMs!;
    final cryptoImpl = crypto ?? AuthCrypto.instance;
    final iters = iterations ?? 600000;
    await _stepCallOptions(options, deadline, 'registerSecure');
    late String salt;
    late String clientHash;
    await _runCrypto('registerSecure', () async {
      salt = cryptoImpl.randomSalt();
      final clientHashBytes = await cryptoImpl.pbkdf2(password, salt, iters);
      clientHash = cryptoImpl.bytesToHex(clientHashBytes);
    });
    final submitOptions =
        await _stepCallOptions(options, deadline, 'registerSecure');
    final body = await _send(TkwfRequest(
      field: 'registerSecure',
      kind: TkwfOperationKind.query,
      variables: {
        'input': {'userName': userName, 'clientHash': clientHash, 'salt': salt},
      },
      variableTypes: const {'input': 'RegisterSecureInput!'},
      selection: 'success message',
      callOptions: submitOptions,
    ));
    return _runDecode(
      'registerSecure',
      () => decodeOperationField<TkwfRegisterResult>(
        body,
        'registerSecure',
        (data) =>
            TkwfRegisterResult.fromJson(_decodeObject(data, 'registerSecure')),
      ),
    );
  }

  // ── External IdP / JWT session ──

  TkwfExternalLoginTransport? _getExternalChannel() {
    final injected = _externalLoginTransport;
    if (injected is TkwfExternalLoginTransport) return injected;
    final primary = _context.transport;
    if (primary is TkwfExternalLoginTransport) return primary;
    if (injected != null) return null;
    return null;
  }

  Future<void> _applyExternalSession(
    ExternalLoginResult result,
    String operation,
  ) async {
    if (result.accessToken.isEmpty) {
      throw DomainClientError(
        "$operation response is missing 'accessToken' (server TokenResponse wire is camelCase).",
        TkwfErrorCodes.jwtSessionInvalid,
      );
    }
    await _commitSession(
      TkwfSession(
        externalSession: ExternalSession(
          accessToken: result.accessToken,
          refreshToken: result.refreshToken,
          expiresAt:
              DateTime.now().millisecondsSinceEpoch + result.expiresIn * 1000,
        ),
      ),
      resetAuthExpiredNotified: true,
    );
  }

  /// External IdP login (JWT session). Requires an external-login-capable
  /// transport (`externalLoginTransport` or a transport implementing
  /// [TkwfExternalLoginTransport]); otherwise fails loud.
  Future<ExternalLoginResult> loginByExternal(
    String channelType,
    Map<String, String> parameters, {
    TkwfCallOptions? options,
  }) async {
    if (channelType.trim().isEmpty) {
      throw DomainClientError(
        'External login failed: channelType must be a non-empty string.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    final hasCode = (parameters['code'] ?? '').isNotEmpty;
    final hasTicket = (parameters['ticket'] ?? '').isNotEmpty;
    if (!hasCode && !hasTicket) {
      throw DomainClientError(
        "External login failed: 'code' (or 'ticket' for the ticket channel) parameter is required.",
        TkwfErrorCodes.invalidArgument,
      );
    }
    final channel = _getExternalChannel();
    if (channel == null) {
      throw DomainClientError(
        'External IdP login requires a REST channel. Configure '
        'TkwfOptions.externalLoginTransport or inject a transport implementing '
        'TkwfExternalLoginTransport (GraphQL transport does not support loginByExternal).',
        TkwfErrorCodes.externalLoginFailed,
      );
    }
    ExternalLoginResult result;
    try {
      result = await channel.loginByExternal(
        channelType: channelType.trim(),
        parameters: parameters,
        options: options,
      );
    } catch (err) {
      await _dispatchError(err);
      rethrow;
    }
    await _applyExternalSession(result, 'External IdP login');
    return result;
  }

  /// Explicit external JWT session refresh (no implicit refresh).
  ///
  /// `JWT_SESSION_INVALID` clears the external session (force re-login);
  /// network/timeout/cancel and other service errors keep the session.
  Future<ExternalLoginResult> refreshJwt({TkwfCallOptions? options}) async {
    final external = _externalSession;
    if (external == null) {
      throw DomainClientError(
        'External session refresh failed: no active JWT session.',
        TkwfErrorCodes.jwtSessionInvalid,
      );
    }
    final channel = _getExternalChannel();
    if (channel == null) {
      throw DomainClientError(
        'External IdP refresh requires a REST channel. Configure '
        'TkwfOptions.externalLoginTransport or inject a transport implementing '
        'TkwfExternalLoginTransport.',
        TkwfErrorCodes.externalLoginFailed,
      );
    }
    try {
      final result = await channel.refreshToken(
        refreshToken: external.refreshToken,
        options: options,
      );
      if (result.accessToken.isEmpty) {
        throw DomainClientError(
          "External session refresh response is missing 'accessToken' (server TokenResponse wire is camelCase).",
          TkwfErrorCodes.jwtSessionInvalid,
        );
      }
      await _commitSession(
        TkwfSession(
          externalSession: ExternalSession(
            accessToken: result.accessToken,
            refreshToken: result.refreshToken,
            expiresAt:
                DateTime.now().millisecondsSinceEpoch + result.expiresIn * 1000,
          ),
        ),
        resetAuthExpiredNotified: true,
      );
      return result;
    } catch (err) {
      Object? cleanupError;
      StackTrace? cleanupStack;
      if (err is DomainClientError &&
          err.code == TkwfErrorCodes.jwtSessionInvalid) {
        try {
          await _clearLocalState();
        } catch (e, st) {
          cleanupError = e;
          cleanupStack = st;
        }
      }
      await _dispatchError(err);
      if (cleanupError != null) {
        Error.throwWithStackTrace(cleanupError, cleanupStack!);
      }
      rethrow;
    }
  }

  // ── Logout / heartbeat ──

  /// Logout: best-effort remote broadcast, then clear local state + storage.
  Future<void> logout({bool broadcast = false, TkwfCallOptions? options}) async {
    if (isAuthenticated) {
      try {
        await _sendRaw(TkwfRequest(
          field: 'logout',
          kind: TkwfOperationKind.mutation,
          variables: {'broadcast': broadcast},
          variableTypes: const {'broadcast': 'Boolean!'},
          selection: 'success',
          callOptions: options,
        ));
      } catch (_) {
        // Best-effort: local state is cleared regardless.
      }
    }
    await _clearLocalState();
  }

  /// Session heartbeat: sends `ping` mutation; returns `null` on failure.
  /// Failures are silent (never routed to global error handlers).
  Future<TkwfPingResult?> ping({TkwfCallOptions? options}) async {
    try {
      final body = await _sendRaw(TkwfRequest(
        field: 'ping',
        kind: TkwfOperationKind.mutation,
        selection: 'success isAuthenticated userName sessionKey',
        callOptions: options,
      ));
      return decodeOperationField<TkwfPingResult>(
        body,
        'ping',
        (data) => TkwfPingResult.fromJson(_decodeObject(data, 'ping')),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _clearLocalState() {
    final inFlight = _clearFuture;
    if (inFlight != null) return inFlight;
    late final Future<void> future;
    future = _serialized(() async {
      try {
        const empty = TkwfSession();
        await _persistSession(empty);
        _applySessionFields(empty);
        _notifySessionChanged();
      } finally {
        if (identical(_clearFuture, future)) _clearFuture = null;
      }
    });
    _clearFuture = future;
    return future;
  }

  // ── Generic call surface ──

  /// Returns a generated service facade bound to this user's live session.
  T use<T extends TkwfService>() {
    return contracts.createService(T, _context) as T;
  }

  /// Creates a generated QueryBuilder for [TEntity] (GraphQL only).
  QueryBuilderBase<T> query<T>() {
    final transport = _context.transport;
    if (transport is! TkwfRawGraphQLTransport) {
      throw DomainClientError(
        'QueryBuilder requires a GraphQL transport '
        '(${transport.runtimeType} does not support executeRawGraphQL).',
        TkwfErrorCodes.invalidArgument,
      );
    }
    return contracts.createQueryBuilder<T>(_context);
  }

  /// Ad-hoc query escape hatch (no generated typing).
  Future<T> queryRaw<T>(
    String field, {
    Map<String, dynamic>? variables,
    Map<String, String>? variableTypes,
    String? selection,
    T Function(Object? data)? decode,
    TkwfCallOptions? options,
  }) async {
    await _validateRawVariables('queryRaw', field, variables, variableTypes);
    final body = await _send(TkwfRequest(
      field: field,
      kind: TkwfOperationKind.query,
      variables: variables,
      variableTypes: variableTypes,
      selection: selection,
      callOptions: options,
    ));
    return _runDecode(
      'queryRaw("$field")',
      () => decodeOperationField<T>(
        body,
        field,
        decode ?? (data) => data as T,
      ),
    );
  }

  /// Ad-hoc mutation escape hatch (no generated typing).
  Future<T> mutate<T>(
    String field, {
    Map<String, dynamic>? variables,
    Map<String, String>? variableTypes,
    String? selection,
    T Function(Object? data)? decode,
    TkwfCallOptions? options,
  }) async {
    await _validateRawVariables('mutate', field, variables, variableTypes);
    final body = await _send(TkwfRequest(
      field: field,
      kind: TkwfOperationKind.mutation,
      variables: variables,
      variableTypes: variableTypes,
      selection: selection,
      callOptions: options,
    ));
    return _runDecode(
      'mutate("$field")',
      () => decodeOperationField<T>(
        body,
        field,
        decode ?? (data) => data as T,
      ),
    );
  }

  // ── Error dispatch ──

  /// Registers a global error handler (multi-subscriber).
  DomainClientUser onGlobalError(
      void Function(DomainClientError error) handler) {
    _globalErrorHandlers.add(handler);
    return this;
  }

  void offGlobalError(void Function(DomainClientError error) handler) {
    _globalErrorHandlers.remove(handler);
  }

  /// Dispatches a [DomainClientError] to user/global handlers.
  ///
  /// For `AUTH_REQUIRED`/`AUTH_EXPIRED` the sessionKey session is cleared from
  /// memory and storage (awaited) before callbacks run; external JWT sessions
  /// are preserved. `onAuthRequired` is deduplicated across concurrent 401s.
  Future<void> handleError(DomainClientError error) async {
    Object? cleanupError;
    StackTrace? cleanupStack;
    switch (error.code) {
      case TkwfErrorCodes.authRequired:
      case TkwfErrorCodes.authExpired:
        try {
          await _clearSessionOnAuthExpired();
        } catch (e, st) {
          cleanupError = e;
          cleanupStack = st;
        }
        break;
      case TkwfErrorCodes.authFailed:
      case TkwfErrorCodes.invalidCredentials:
        _safeInvoke(onAuthFailed);
        break;
      default:
        final handler = onServiceError;
        if (handler != null) {
          try {
            handler(error);
          } catch (_) {
            // Callback exceptions are isolated.
          }
        }
        break;
    }

    for (final handler in List.of(_globalErrorHandlers)) {
      try {
        handler(error);
      } catch (_) {
        // Global handler exceptions are isolated.
      }
    }

    if (cleanupError != null) {
      Error.throwWithStackTrace(cleanupError, cleanupStack!);
    }
  }

  Future<void> _clearSessionOnAuthExpired() async {
    if (_externalSession == null && (_sessionKey != null || isAuthenticated)) {
      await _clearLocalState();
    }
    if (!_authExpiredNotified) {
      _authExpiredNotified = true;
      _safeInvoke(onAuthRequired);
    }
  }

  void _safeInvoke(void Function()? callback) {
    if (callback == null) return;
    try {
      callback();
    } catch (_) {
      // Callback exceptions are isolated.
    }
  }

  Future<void> _dispatchError(Object error) async {
    final e = error is DomainClientError
        ? error
        : DomainClientError(error.toString(), TkwfErrorCodes.unknown,
            cause: error);
    await handleError(e);
  }
}

/// Host-side bridge implemented by `TkwfHost`.
abstract class TkwfHostBridge {
  void onSessionChanged();
}
