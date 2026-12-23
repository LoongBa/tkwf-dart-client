import 'dart:async';

import 'event.dart';
import 'request.dart';

/// Retry policy mirroring ts-client `TransportOptions.retry`.
class TkwfRetryConfig {
  const TkwfRetryConfig({
    this.maxAttempts = 3,
    this.baseDelaySeconds = 1,
    this.maxDelaySeconds = 10,
    this.jitter = true,
    this.retryOn = const ['NETWORK_ERROR', 'SERVER_ERROR'],
    this.retryMutations = false,
  });

  /// Total attempts including the first call.
  final int maxAttempts;
  final num baseDelaySeconds;
  final num maxDelaySeconds;
  final bool jitter;
  final List<String> retryOn;

  /// Mutations are not retried by default; when true they are retried only if
  /// the operation carries a non-empty `idempotencyKey` / `idempotency_key`.
  final bool retryMutations;
}

/// Request context handed to interceptors and retry logic.
class RequestContext {
  RequestContext({
    required this.field,
    required this.type,
    this.variables,
    this.variableTypes,
    this.callOptions,
    required this.timestamp,
  });

  String field;
  TkwfOperationKind type;
  Map<String, dynamic>? variables;
  Map<String, String>? variableTypes;
  TkwfCallOptions? callOptions;
  String timestamp;
}

/// Response context handed to `onResponse`.
class ResponseContext {
  ResponseContext({
    required this.data,
    required this.durationMs,
    required this.request,
    this.events,
  });

  final Object? data;
  final num durationMs;
  final RequestContext request;
  final List<RpcEventData>? events;
}

/// Context handed to the `onSign` callback.
class TkwfSignContext {
  const TkwfSignContext({
    required this.url,
    required this.method,
    required this.headers,
    required this.body,
    required this.timestamp,
  });

  final String url;
  final String method;
  final Map<String, String> headers;
  final String? body;
  final String timestamp;
}

typedef TkwfSignHandler = FutureOr<Map<String, String>> Function(
  TkwfSignContext context,
);

typedef TkwfRequestInterceptor = FutureOr<RequestContext?> Function(
  RequestContext request,
);

typedef TkwfResponseInterceptor = void Function(ResponseContext response);

/// Options shared by HTTP-based transports.
class TransportOptions {
  const TransportOptions({
    required this.url,
    this.signHandler,
    this.onRequest,
    this.onResponse,
    this.retry,
    this.tenantId,
    this.tenantIdProvider,
    this.httpClient,
  });

  final String url;
  final TkwfSignHandler? signHandler;
  final TkwfRequestInterceptor? onRequest;
  final TkwfResponseInterceptor? onResponse;
  final TkwfRetryConfig? retry;

  /// Static `X-Tenant-Id` value (null/absent = inherit off, suppress via Zone).
  final Object? tenantId;

  /// Dynamic tenant source; takes precedence over [tenantId].
  final Object? Function()? tenantIdProvider;

  /// Injected `package:http` client (tests use `MockClient`).
  final Object? httpClient;
}

/// Core transport contract: returns the full JSON response body.
abstract class TkwfTransport {
  Future<Map<String, dynamic>> execute(TkwfRequest request);

  /// Releases resources (HTTP client, timers). Idempotent.
  Future<void> close() async {}
}

/// v4.10.188 (C-1 / R1 M-4): capability marker — the transport returns the raw operation result
/// (REST flat DTO) instead of a GraphQL `{data: {field: ...}}` envelope. `TkwfService` checks
/// this marker and decodes the flat body directly (explicit capability, no field-name guessing).
mixin TkwfRawResultTransport on TkwfTransport {}

/// Capability interface: raw GraphQL document execution (QueryBuilder).
abstract class TkwfRawGraphQLTransport extends TkwfTransport {
  Future<Map<String, dynamic>> executeRawGraphQL(
    String query, {
    String? sessionKey,
    String? bearerToken,
    TkwfCallOptions? options,
  });
}

/// Capability interface: external IdP login / JWT refresh (REST only).
abstract class TkwfExternalLoginTransport extends TkwfTransport {
  Future<ExternalLoginResult> loginByExternal({
    required String channelType,
    required Map<String, String> parameters,
    TkwfCallOptions? options,
  });

  Future<ExternalLoginResult> refreshToken({
    required String refreshToken,
    TkwfCallOptions? options,
  });
}

/// v4.10.188 (C-1): multipart upload payload (text fields + one file field) carried through
/// `BaseHttpTransport.executeHttp` so uploadFile shares the full CallOptions/retry/hooks pipeline.
class TkwfMultipartPayload {
  const TkwfMultipartPayload({
    required this.fieldName,
    required this.fileName,
    required this.bytes,
    this.contentType,
    this.fields = const <String, String>{},
  });

  final String fieldName;
  final String fileName;
  final List<int> bytes;
  final String? contentType;
  final Map<String, String> fields;
}

/// Capability interface: multipart file upload (REST only).
abstract class TkwfUploadTransport extends TkwfTransport {
  Future<T> uploadFile<T>(
    String field,
    TkwfUploadFile file, {
    String fieldName = 'file',
    Map<String, String>? extraFields,
    String? sessionKey,
    String? bearerToken,
    T Function(Map<String, dynamic> json)? decode,
    TkwfCallOptions? options,
  });
}
