import 'dart:async';
import 'dart:convert';
import 'dart:io' show HandshakeException, SocketException;
import 'dart:math';

import 'package:http/http.dart' as http;

import 'cancel.dart';
import 'error.dart';
import 'event.dart';
import 'request.dart';
import 'tenant.dart';
import 'transport.dart';

/// Error metadata parsed from a ProblemDetails / JSON error body.
class ParsedErrorMeta {
  const ParsedErrorMeta({
    this.translationKey,
    this.messageArgs,
    this.traceId,
    this.details,
  });

  final String? translationKey;
  final List<Object?>? messageArgs;
  final String? traceId;
  final Object? details;
}

/// Common HTTP lifecycle: onRequest → tenant header → sign → send+retry →
/// parseResponse → onResponse. Subclasses implement [parseResponse] (and may
/// override [extractEvents]).
abstract class BaseHttpTransport extends TkwfTransport {
  BaseHttpTransport(TransportOptions options)
      : options = options,
        retry = options.retry ?? defaultRetry {
    final injected = options.httpClient;
    _client = injected is http.Client ? injected : http.Client();
    _ownsClient = injected is! http.Client;
  }

  static const TkwfRetryConfig defaultRetry = TkwfRetryConfig();

  final TransportOptions options;
  final TkwfRetryConfig retry;
  late final http.Client _client;
  late final bool _ownsClient;

  @override
  Future<void> close() async {
    if (_ownsClient) {
      _client.close();
    }
  }

  /// Parses the protocol response JSON; may throw [DomainClientError] for
  /// protocol-level errors (GraphQL `errors`, etc.). Returns the full body.
  Map<String, dynamic> parseResponse(Object? json, int status);

  /// Extracts RPC event payloads from a successful response.
  List<RpcEventData>? extractEvents(
    Object? json,
    Map<String, String> headers,
  ) =>
      null;

  /// Executes the HTTP lifecycle for an already-built request.
  Future<Map<String, dynamic>> executeHttp(
    ({
      String url,
      String method,
      Map<String, String> headers,
      String? body
    }) request,
    RequestContext ctx,
  ) async {
    final startTime = DateTime.now();

    // ① onRequest interceptor (may return a modified context to merge).
    final onRequest = options.onRequest;
    if (onRequest != null) {
      final modified = await onRequest(ctx);
      if (modified != null && !identical(modified, ctx)) {
        ctx.field = modified.field;
        ctx.type = modified.type;
        if (modified.variables != null) ctx.variables = modified.variables;
        if (modified.variableTypes != null) {
          ctx.variableTypes = modified.variableTypes;
        }
        if (modified.cancel != null) ctx.cancel = modified.cancel;
      }
    }

    // ①b Tenant propagation: X-Tenant-Id (three-state; explicit header wins).
    final tenantId = resolveTenantId();
    final hasTenantHeader =
        request.headers.keys.any((k) => k.toLowerCase() == 'x-tenant-id');
    if (tenantId != null && !hasTenantHeader) {
      request.headers['X-Tenant-Id'] = tenantId;
    }

    // ② signHandler — merges extra headers.
    final signHandler = options.signHandler;
    if (signHandler != null) {
      final extra = await signHandler(TkwfSignContext(
        url: request.url,
        method: request.method,
        headers: request.headers,
        body: request.body,
        timestamp: ctx.timestamp,
      ));
      request.headers.addAll(extra);
    }

    // ③ HTTP send + retry.
    final result = await _executeWithRetry(
      () => _sendOnce(request, ctx),
      ctx,
    );

    // ④ onResponse callback.
    final elapsed = DateTime.now().difference(startTime);
    final durationMs = elapsed.inMicroseconds / 1000;
    final events = extractEvents(result.json, result.headers);
    final onResponse = options.onResponse;
    if (onResponse != null) {
      onResponse(ResponseContext(
        data: result.data,
        durationMs: durationMs,
        request: ctx,
        events: (events == null || events.isEmpty) ? null : events,
      ));
    }
    return result.data;
  }

  /// Resolves `X-Tenant-Id`: Zone override > `tenantIdProvider` > `tenantId`.
  String? resolveTenantId() {
    final scope = TkwfTenantScope.current();
    switch (scope) {
      case TenantSuppress():
        return null;
      case TenantSpecific(:final id):
        return id;
      case TenantInherit():
        final provider = options.tenantIdProvider;
        final raw = provider != null ? provider() : options.tenantId;
        if (raw == null) return null;
        final text = raw.toString().trim();
        return text.isEmpty ? null : text;
    }
  }

  /// Parses error envelope fields from a ProblemDetails / JSON error body.
  static ParsedErrorMeta parseErrorMeta(String bodyText) {
    if (bodyText.isEmpty) return const ParsedErrorMeta();
    try {
      final decoded = jsonDecode(bodyText);
      if (decoded is! Map) return const ParsedErrorMeta();
      final body = Map<String, dynamic>.from(decoded);
      final translationKey = body['translationKey'];
      final rawArgs = body['messageArgs'];
      final traceId = body['traceId'];
      return ParsedErrorMeta(
        translationKey: translationKey is String && translationKey.isNotEmpty
            ? translationKey
            : null,
        messageArgs: rawArgs is List ? List<Object?>.from(rawArgs) : null,
        traceId: traceId is String && traceId.isNotEmpty ? traceId : null,
        details: body,
      );
    } catch (_) {
      return const ParsedErrorMeta();
    }
  }

  /// Builds a [DomainClientError] carrying parsed envelope fields.
  static DomainClientError errorWithMeta(
    String message,
    String code,
    int httpStatus, {
    ParsedErrorMeta meta = const ParsedErrorMeta(),
    Object? cause,
    num? retryAfterSeconds,
  }) {
    return DomainClientError(
      message,
      code,
      cause: cause,
      httpStatus: httpStatus,
      retryAfterSeconds: retryAfterSeconds,
      translationKey: meta.translationKey,
      messageArgs: meta.messageArgs,
      traceId: meta.traceId,
      details: meta.details,
    );
  }

  /// Parses and validates an absolute `http(s)` endpoint URL.
  ///
  /// Endpoint configuration errors fail loud as
  /// `DomainClientError(INVALID_ARGUMENT)` before any network attempt; they are
  /// never classified as `NETWORK_ERROR` and never retried.
  static Uri parseEndpoint(String url) {
    final Uri uri;
    try {
      uri = Uri.parse(url);
    } on FormatException catch (err) {
      throw DomainClientError(
        'Invalid transport URL "$url": ${err.message}',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
    }
    final scheme = uri.scheme.toLowerCase();
    if ((scheme != 'http' && scheme != 'https') || uri.host.isEmpty) {
      throw DomainClientError(
        'Invalid transport URL "$url": expected an absolute http(s) URL with a host.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    return uri;
  }

  /// Case-insensitive header lookup (custom clients may not lowercase names).
  static String? headerValue(Map<String, String> headers, String name) {
    final lower = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == lower) return entry.value;
    }
    return null;
  }

  Future<
      ({
        Map<String, dynamic> data,
        Object? json,
        Map<String, String> headers
      })> _sendOnce(
    ({
      String url,
      String method,
      Map<String, String> headers,
      String? body
    }) request,
    RequestContext ctx,
  ) async {
    final cancel = ctx.cancel;
    if (cancel != null && cancel.isCancelled) {
      throw DomainClientError('Request cancelled', TkwfErrorCodes.cancelled);
    }

    final uri = parseEndpoint(request.url);
    Future<http.Response> send() async {
      final req = http.Request(request.method, uri);
      req.headers.addAll(request.headers);
      final body = request.body;
      if (body != null && body.isNotEmpty) {
        req.body = body;
      }
      final streamed = await _client.send(req);
      return http.Response.fromStream(streamed);
    }

    http.Response response;
    try {
      response = cancel != null ? await cancel.guard(send()) : await send();
    } catch (err) {
      if (cancel != null && cancel.isCancelled) {
        throw DomainClientError('Request cancelled', TkwfErrorCodes.cancelled,
            cause: err);
      }
      if (err is DomainClientError) rethrow;
      if (err is SocketException ||
          err is TimeoutException ||
          err is http.ClientException ||
          err is HandshakeException) {
        throw DomainClientError('Network error', TkwfErrorCodes.networkError,
            cause: err);
      }
      // Unknown/programming errors are not network failures: rethrow as-is
      // (never classify as NETWORK_ERROR / retry).
      rethrow;
    }

    final bodyText = response.body;
    final status = response.statusCode;

    if (status == 401) {
      final errCode = toErrorCode(401, responseBody: bodyText);
      final message = errCode == TkwfErrorCodes.authRequired
          ? '未登录或会话已过期'
          : (errCode == TkwfErrorCodes.authFailed ||
                  errCode == TkwfErrorCodes.invalidCredentials)
              ? '登录失败，用户名或密码错误'
              : 'Session expired';
      throw errorWithMeta(
        message,
        errCode,
        401,
        meta: parseErrorMeta(bodyText),
      );
    }

    if (status == 429) {
      Map<String, dynamic>? bodyMap;
      if (bodyText.isNotEmpty) {
        try {
          final decoded = jsonDecode(bodyText);
          if (decoded is Map) bodyMap = Map<String, dynamic>.from(decoded);
        } catch (_) {
          // Non-JSON body: fall back to Retry-After header.
        }
      }
      final retryAfterSeconds = parseRetryAfterSeconds(
        body: bodyMap,
        retryAfterHeader: headerValue(response.headers, 'retry-after'),
      );
      throw errorWithMeta(
        'Rate limited',
        TkwfErrorCodes.rateLimited,
        429,
        meta: parseErrorMeta(bodyText),
        retryAfterSeconds: retryAfterSeconds,
      );
    }

    if (status < 200 || status >= 300) {
      final errCode = toErrorCode(status, responseBody: bodyText);
      throw errorWithMeta(
        'HTTP $status',
        errCode,
        status,
        meta: parseErrorMeta(bodyText),
      );
    }

    Object? json;
    try {
      json =
          bodyText.isEmpty ? const <String, dynamic>{} : jsonDecode(bodyText);
    } catch (err) {
      throw DomainClientError(
        'Invalid JSON response',
        TkwfErrorCodes.unknown,
        cause: err,
        httpStatus: status,
      );
    }
    final data = parseResponse(json, status);
    return (
      data: data,
      json: json,
      headers: Map<String, String>.from(response.headers),
    );
  }

  Future<
      ({
        Map<String, dynamic> data,
        Object? json,
        Map<String, String> headers
      })> _executeWithRetry(
    Future<
                ({
                  Map<String, dynamic> data,
                  Object? json,
                  Map<String, String> headers
                })>
            Function()
        fn,
    RequestContext ctx, [
    int attempt = 0,
  ]) async {
    try {
      return await fn();
    } catch (err) {
      final retryableError =
          err is DomainClientError && retry.retryOn.contains(err.code);
      final isRetryable = retryableError &&
          attempt + 1 < retry.maxAttempts &&
          isOperationRetryable(err, ctx, retry.retryMutations);
      if (isRetryable) {
        final delayMs = calculateBackoff(
              attempt + 1,
              retry.baseDelaySeconds,
              retry.maxDelaySeconds,
              retry.jitter,
            ) *
            1000;
        await delay(Duration(milliseconds: delayMs.round()), ctx.cancel);
        return _executeWithRetry(fn, ctx, attempt + 1);
      }
      rethrow;
    }
  }

  /// Unified exclusion set (v4.10.172) takes precedence over explicit `retryOn`:
  /// RATE_LIMITED / INVALID_ARGUMENT / CANCELLED / TIMEOUT never auto-retry;
  /// queries retry per `retryOn`; mutations only when enabled and the request
  /// carries a non-empty idempotency key.
  static bool isOperationRetryable(
    DomainClientError err,
    RequestContext ctx,
    bool retryMutations,
  ) {
    if (err.code == TkwfErrorCodes.rateLimited ||
        err.code == TkwfErrorCodes.invalidArgument ||
        err.code == TkwfErrorCodes.cancelled ||
        err.code == TkwfErrorCodes.timeout) {
      return false;
    }
    if (ctx.type == TkwfOperationKind.query) return true;
    if (!retryMutations) return false;
    final vars = ctx.variables ?? const <String, dynamic>{};
    for (final key in const ['idempotencyKey', 'idempotency_key']) {
      final v = vars[key];
      if (v is String && v.trim().isNotEmpty) return true;
    }
    return false;
  }

  /// Backoff wait interruptible by [cancel] (throws CANCELLED when cancelled).
  static Future<void> delay(Duration duration, TkwfCancelToken? cancel) async {
    if (cancel == null) {
      await Future<void>.delayed(duration);
      return;
    }
    cancel.throwIfCancelled();
    final completer = Completer<void>();
    final timer = Timer(duration, () {
      if (!completer.isCompleted) completer.complete();
    });
    cancel.whenCancelled.then((_) {
      if (!completer.isCompleted) {
        timer.cancel();
        completer.completeError(
          DomainClientError('Request cancelled', TkwfErrorCodes.cancelled),
        );
      }
    });
    return completer.future;
  }

  /// Exponential backoff with optional jitter (seconds).
  static double calculateBackoff(
    int attempt,
    num baseSeconds,
    num maxSeconds,
    bool jitter, {
    Random? random,
  }) {
    final delay = min(baseSeconds * pow(2, attempt - 1).toDouble(), maxSeconds)
        .toDouble();
    if (!jitter) return delay;
    final rng = random ?? Random();
    return delay * (0.5 + rng.nextDouble() * 0.5);
  }
}
