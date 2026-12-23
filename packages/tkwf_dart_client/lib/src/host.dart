import 'dart:async';

import 'auth_state.dart';
import 'contracts.dart';
import 'domain_client_user.dart';
import 'error.dart';
import 'event.dart';
import 'graphql_transport.dart';
import 'rest_transport.dart';
import 'session.dart';
import 'storage.dart';
import 'transport.dart';

/// Transport selector for [TkwfHost].
enum TkwfTransportType { graphql, rest }

/// Session heartbeat configuration.
///
/// `Timer.periodic` runs only when [isActive] returns true (bind to
/// `AppLifecycleListener` in Flutter). Minimum interval is 1 minute; default 5.
class TkwfHeartbeatConfig {
  const TkwfHeartbeatConfig({
    this.interval = const Duration(minutes: 5),
    this.handler,
    this.isActive,
  });

  final Duration interval;
  final Future<void> Function()? handler;
  final bool Function()? isActive;
}

/// Host options (≙ ts-client `DomainHostClientOptions` + Dart additions).
class TkwfOptions {
  const TkwfOptions({
    this.endpoint = '/graphql',
    this.transportType = TkwfTransportType.graphql,
    this.storage,
    this.retry,
    this.httpClient,
    this.transport,
    this.externalLoginTransport,
    this.useSecureLogin = true,
    this.onSign,
    this.onRequest,
    this.onResponse,
    this.onGlobalError,
    this.onUnauthorized,
    this.onAuthRequired,
    this.onAuthFailed,
    this.onServiceError,
    this.heartbeat,
    this.tenantId,
    this.tenantIdProvider,
    this.restPathPrefix = '/api',
    this.restUrlMap,
    this.restOperations,
    this.restModulePrefixes,
    this.restPrefixDiagnostics = 'warn',
    this.restPrefixManifestPath = '/_tk/rest-routing',
    this.onRestPrefixDrift,
  });

  final String endpoint;
  final TkwfTransportType transportType;
  final TkwfStorage? storage;
  final TkwfRetryConfig? retry;

  /// Optional `package:http` `Client` override for the built-in HTTP
  /// transports (tests inject `MockClient`). Ignored when [transport] is set.
  final Object? httpClient;

  /// Injected custom transport (highest priority; ignores transportType/endpoint).
  final TkwfTransport? transport;

  /// Dedicated REST channel for external IdP login / JWT refresh.
  final TkwfTransport? externalLoginTransport;

  final bool useSecureLogin;
  final TkwfSignHandler? onSign;
  final TkwfRequestInterceptor? onRequest;
  final TkwfResponseInterceptor? onResponse;
  final void Function(DomainClientError error)? onGlobalError;

  /// Convenience alias invoked on session expiry (`AUTH_REQUIRED`/`AUTH_EXPIRED`).
  final void Function()? onUnauthorized;
  final void Function()? onAuthRequired;
  final void Function()? onAuthFailed;
  final void Function(DomainClientError error)? onServiceError;
  final TkwfHeartbeatConfig? heartbeat;
  final Object? tenantId;
  final Object? Function()? tenantIdProvider;

  // ── v4.10.188 (C-1): REST 运行期配置（仅 transportType == rest 生效；endpoint 须为 host 根 URL）──
  final String restPathPrefix;
  final Map<String, String>? restUrlMap;
  final Map<String, TkwfRestOperationMeta>? restOperations;
  final Map<String, String>? restModulePrefixes;
  final String restPrefixDiagnostics;
  final String restPrefixManifestPath;
  final void Function(List<TkwfRestPrefixDrift> drifts)? onRestPrefixDrift;
}

/// Application-level host instance (not a global singleton).
///
/// Construct synchronously without reading storage; call [bootstrap] once on
/// cold start. Multi-scenario = multiple [TkwfHost] instances.
class TkwfHost implements TkwfContextDelegate, TkwfHostBridge {
  TkwfHost._(this.storageKey, this.contracts, TkwfOptions options)
      : _options = options,
        _storage = options.storage ?? InMemoryStorage() {
    _transport = _buildTransport(options);
    _facade = DomainClientUser.internal(
      storage: _storage,
      storageKey: storageKey,
      useSecureLogin: options.useSecureLogin,
      externalLoginTransport: options.externalLoginTransport,
      contracts: contracts,
    );
    _facade.attach(context: TkwfContext(this), bridge: this);
    _facade.onAuthRequired = options.onAuthRequired ?? options.onUnauthorized;
    _facade.onAuthFailed = options.onAuthFailed;
    _facade.onServiceError = options.onServiceError;
    final onGlobalError = options.onGlobalError;
    if (onGlobalError != null) {
      _facade.onGlobalError(onGlobalError);
    }
  }

  /// Creates a host instance. No IO happens here.
  static TkwfHost init({
    required String storageKey,
    required TkwfContracts contracts,
    TkwfOptions options = const TkwfOptions(),
  }) {
    return TkwfHost._(storageKey, contracts, options);
  }

  final String storageKey;
  final TkwfContracts contracts;
  final TkwfOptions _options;
  final TkwfStorage _storage;
  late final TkwfTransport _transport;
  late final DomainClientUser _facade;
  final TkwfEventBus _eventBus = TkwfEventBus();
  final StreamController<TkwfAuthState> _authController =
      StreamController<TkwfAuthState>.broadcast(sync: true);

  bool _bootstrapped = false;
  bool _restoring = false;
  bool _disposed = false;
  Future<void>? _bootstrapFuture;
  Timer? _heartbeatTimer;
  TkwfAuthState _lastEmitted = const TkwfAuthUninitialized();

  TkwfTransport _buildTransport(TkwfOptions options) {
    final injected = options.transport;
    if (injected != null) return injected;
    void onResponse(ResponseContext res) {
      options.onResponse?.call(res);
      final events = res.events;
      if (events != null && events.isNotEmpty) {
        _eventBus.dispatch(events);
      }
    }

    switch (options.transportType) {
      case TkwfTransportType.graphql:
        return GraphQLTransport(TransportOptions(
          url: options.endpoint,
          signHandler: options.onSign,
          onRequest: options.onRequest,
          onResponse: onResponse,
          retry: options.retry,
          tenantId: options.tenantId,
          tenantIdProvider: options.tenantIdProvider,
          httpClient: options.httpClient,
        ));
      case TkwfTransportType.rest:
        return TkwfRestTransport(TkwfRestTransportOptions(
          url: options.endpoint,
          signHandler: options.onSign,
          onRequest: options.onRequest,
          onResponse: onResponse,
          retry: options.retry,
          tenantId: options.tenantId,
          tenantIdProvider: options.tenantIdProvider,
          httpClient: options.httpClient,
          pathPrefix: options.restPathPrefix,
          urlMap: options.restUrlMap,
          restOperations: options.restOperations,
          restModulePrefixes: options.restModulePrefixes,
          restPrefixDiagnostics: options.restPrefixDiagnostics,
          restPrefixManifestPath: options.restPrefixManifestPath,
          onRestPrefixDrift: options.onRestPrefixDrift,
        ));
    }
  }

  // ── TkwfContextDelegate ──

  @override
  TkwfTransport get transport => _transport;

  @override
  ({String? sessionKey, String? bearerToken}) resolveAuth() {
    final external = _facade.externalSession;
    if (external != null) {
      return (sessionKey: null, bearerToken: external.accessToken);
    }
    final key = _facade.currentSessionKey;
    return (
      sessionKey: (key != null && key.isNotEmpty) ? key : null,
      bearerToken: null,
    );
  }

  @override
  Future<void> dispatchError(Object error) async {
    final e = error is DomainClientError
        ? error
        : DomainClientError(error.toString(), TkwfErrorCodes.unknown,
            cause: error);
    await _facade.handleError(e);
  }

  @override
  void onSessionChanged() {
    if (_disposed) return;
    _emitState();
    _syncHeartbeat();
  }

  // ── Lifecycle ──

  /// Restores the persisted session once (single-flight, idempotent).
  ///
  /// Reads storage exactly once; corrupted JSON clears the key and reports a
  /// diagnostic through `onGlobalError`; storage read exceptions propagate.
  Future<void> bootstrap() {
    if (_bootstrapped) return Future<void>.value();
    final existing = _bootstrapFuture;
    if (existing != null) return existing;
    final future = _doBootstrap();
    _bootstrapFuture = future;
    return future;
  }

  Future<void> _doBootstrap() async {
    _restoring = true;
    _emitState();
    try {
      final raw = await _storage.read(storageKey);
      if (raw != null) {
        if (raw.trim().isEmpty) {
          // N-6: empty/whitespace stored values are stale too — clear the key
          // and report once instead of re-reading them on every cold start.
          await _storage.delete(storageKey);
          _reportDiagnostic(DomainClientError(
            'Stored session is empty or has no usable session and was cleared.',
            TkwfErrorCodes.unknown,
          ));
        } else {
          try {
            final session = TkwfSession.fromJsonString(raw);
            if (session != null) {
              _facade.applyRestoredSession(session);
            } else {
              // Valid JSON that carries no usable session (e.g. `{}` or an empty
              // accessToken): clear the stale key and report like corrupted JSON.
              await _storage.delete(storageKey);
              _reportDiagnostic(DomainClientError(
                'Stored session JSON has no usable session and was cleared.',
                TkwfErrorCodes.unknown,
              ));
            }
          } on FormatException catch (err) {
            await _storage.delete(storageKey);
            _reportDiagnostic(DomainClientError(
              'Stored session is corrupted and was cleared.',
              TkwfErrorCodes.unknown,
              cause: err,
            ));
          }
        }
      }
    } catch (err) {
      _restoring = false;
      _bootstrapFuture = null;
      _emitState();
      rethrow;
    }
    _restoring = false;
    _bootstrapped = true;
    _emitState();
    _syncHeartbeat();
  }

  void _reportDiagnostic(DomainClientError error) {
    final handler = _options.onGlobalError;
    if (handler == null) return;
    try {
      handler(error);
    } catch (_) {
      // Diagnostic handlers are isolated.
    }
  }

  // ── Synchronous accessors ──

  /// Current authentication state snapshot.
  TkwfAuthState get authState {
    if (!_bootstrapped) {
      return _restoring
          ? const TkwfAuthRestoring()
          : const TkwfAuthUninitialized();
    }
    final external = _facade.externalSession;
    if (external != null) return TkwfExternalJwtAuth(external);
    final key = _facade.currentSessionKey;
    if (key != null && key.isNotEmpty) {
      return TkwfSessionKeyAuth(
        sessionKey: key,
        userName: _facade.userName,
        displayName: _facade.displayName,
      );
    }
    return const TkwfAuthUnauthenticated();
  }

  /// Broadcast stream of auth state changes.
  Stream<TkwfAuthState> get authChanges => _authController.stream;

  bool get isAuthenticated => _facade.isAuthenticated;

  /// Authenticated user facade, or `null` when not authenticated.
  DomainClientUser? get currentUser =>
      (_bootstrapped && _facade.isAuthenticated) ? _facade : null;

  /// Synchronous user facade.
  ///
  /// Throws [StateError] before [bootstrap]; throws
  /// `DomainClientError(AUTH_REQUIRED)` when not authenticated.
  DomainClientUser get user {
    if (!_bootstrapped) {
      throw StateError(
        'TkwfHost.user accessed before bootstrap(). Await host.bootstrap() first.',
      );
    }
    if (!_facade.isAuthenticated) {
      throw DomainClientError(
        'No session found. User is not authenticated.',
        TkwfErrorCodes.authRequired,
      );
    }
    return _facade;
  }

  /// Anonymous entry facade (does not read storage).
  DomainClientUser get guest => _facade;

  TkwfEventBus getEventBus() => _eventBus;

  void Function() onEvent(String name, void Function(RpcEventData) handler) =>
      _eventBus.on(name, handler);

  // ── Auth state emission ──

  void _emitState() {
    if (_disposed) return;
    final state = authState;
    if (state == _lastEmitted) return;
    _lastEmitted = state;
    if (!_authController.isClosed) {
      _authController.add(state);
    }
  }

  // ── Heartbeat ──

  void _syncHeartbeat() {
    final cfg = _options.heartbeat;
    if (cfg == null || _disposed) return;
    if (_facade.isAuthenticated) {
      _heartbeatTimer ??= _createHeartbeatTimer(cfg);
    } else {
      _heartbeatTimer?.cancel();
      _heartbeatTimer = null;
    }
  }

  Timer _createHeartbeatTimer(TkwfHeartbeatConfig cfg) {
    const minimum = Duration(minutes: 1);
    final interval = cfg.interval < minimum ? minimum : cfg.interval;
    return Timer.periodic(interval, (_) {
      if (_disposed) return;
      final active = cfg.isActive?.call() ?? true;
      if (!active) return;
      unawaited(_runHeartbeat(cfg));
    });
  }

  Future<void> _runHeartbeat(TkwfHeartbeatConfig cfg) async {
    try {
      final handler = cfg.handler;
      if (handler != null) {
        await handler();
      } else {
        await _facade.ping();
      }
    } catch (_) {
      // Heartbeat failures are always silent.
    }
  }

  // ── Dispose ──

  /// Stops heartbeat, clears event bus, closes streams and releases transport.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
    _eventBus.clear();
    if (!_authController.isClosed) {
      await _authController.close();
    }
    await _transport.close();
  }
}
