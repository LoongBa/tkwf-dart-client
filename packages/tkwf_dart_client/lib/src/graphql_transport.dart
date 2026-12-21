import 'dart:convert';

import 'base_http_transport.dart';
import 'error.dart';
import 'event.dart';
import 'request.dart';
import 'transport.dart';

/// GraphQL transport: builds the GraphQL document from a [TkwfRequest] and
/// delegates the HTTP lifecycle to [BaseHttpTransport].
///
/// Returns the full JSON response body (`{data, errors?, extensions?}`);
/// services extract `data[field]`. Invalid documents never reach HTTP retry:
/// GraphQL `errors` are mapped to [DomainClientError] and not retried.
class GraphQLTransport extends BaseHttpTransport
    implements TkwfRawGraphQLTransport {
  GraphQLTransport(super.options);

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) {
    final variables = request.variables;
    final variableTypes = request.variableTypes;
    final varNames = variables?.keys.toList() ?? const <String>[];
    final varDecl = varNames.isEmpty
        ? ''
        : '(${varNames.map((v) => '\$$v: ${_resolveVariableType(v, variables![v], variableTypes?[v])}').join(', ')})';
    final varPass = varNames.isEmpty
        ? ''
        : '(${varNames.map((v) => '$v: \$$v').join(', ')})';
    final selection = request.selection;
    final sel =
        (selection != null && selection.isNotEmpty) ? ' { $selection }' : '';
    final document =
        '${request.kind.name}$varDecl { ${request.field}$varPass$sel }';

    final headers = _authHeaders(request.sessionKey, request.bearerToken);

    final timestamp = DateTime.now().toUtc().toIso8601String();
    final ctx = RequestContext(
      field: request.field,
      type: request.kind,
      variables: variables,
      variableTypes: variableTypes,
      callOptions: request.callOptions,
      timestamp: timestamp,
    );

    final payload = <String, dynamic>{'query': document};
    if (variables != null) payload['variables'] = variables;

    return executeHttp(
      (
        url: options.url,
        method: 'POST',
        headers: headers,
        body: jsonEncode(payload),
      ),
      ctx,
    );
  }

  @override
  Map<String, dynamic> parseResponse(Object? json, int status) {
    if (json is! Map) {
      throw DomainClientError(
        'Malformed GraphQL response',
        TkwfErrorCodes.invalidArgument,
        httpStatus: status,
      );
    }
    final map = Map<String, dynamic>.from(json);
    final errors = map['errors'];
    if (errors is List && errors.isNotEmpty) {
      final first = errors.first;
      String message = 'GraphQL error';
      String? translationKey;
      List<Object?>? messageArgs;
      String? traceId;
      if (first is Map) {
        final rawMessage = first['message'];
        if (rawMessage is String) message = rawMessage;
        final ext = first['extensions'];
        if (ext is Map) {
          final tk = ext['translationKey'];
          if (tk is String && tk.isNotEmpty) translationKey = tk;
          final args = ext['messageArgs'];
          if (args is List) messageArgs = List<Object?>.from(args);
          final tid = ext['traceId'];
          if (tid is String && tid.isNotEmpty) traceId = tid;
        }
      }
      final errCode = toErrorCode(status, graphqlErrors: errors);
      throw DomainClientError(
        message,
        errCode,
        httpStatus: status,
        translationKey: translationKey,
        messageArgs: messageArgs,
        traceId: traceId,
        details: errors,
      );
    }
    return map;
  }

  @override
  List<RpcEventData>? extractEvents(Object? json, Map<String, String> headers) {
    if (json is! Map) return null;
    final extensions = json['extensions'];
    if (extensions is! Map) return null;
    final tkwf = extensions['tkwf'];
    if (tkwf is! Map) return null;
    final events = tkwf['events'];
    if (events is! List || events.isEmpty) return null;
    final parsed = parseRpcEventEnvelope({'events': events});
    return parsed.isEmpty ? null : parsed;
  }

  @override
  Future<Map<String, dynamic>> executeRawGraphQL(
    String query, {
    String? sessionKey,
    String? bearerToken,
    TkwfCallOptions? options,
  }) {
    final headers = _authHeaders(sessionKey, bearerToken);
    final timestamp = DateTime.now().toUtc().toIso8601String();
    final ctx = RequestContext(
      field: 'raw',
      type: TkwfOperationKind.query,
      callOptions: options,
      timestamp: timestamp,
    );
    return executeHttp(
      (
        url: this.options.url,
        method: 'POST',
        headers: headers,
        body: jsonEncode({'query': query}),
      ),
      ctx,
    );
  }
}

/// Builds authentication headers using trimmed credentials.
///
/// Whitespace-only credentials and supplying both `X-Session-Key` and
/// `Authorization: Bearer` fail loud as `INVALID_ARGUMENT` before any HTTP call.
Map<String, String> _authHeaders(
    String? rawSessionKey, String? rawBearerToken) {
  final rawSession = rawSessionKey ?? '';
  final rawBearer = rawBearerToken ?? '';
  final sessionKey = rawSession.trim();
  final bearerToken = rawBearer.trim();
  if (rawSession.isNotEmpty && sessionKey.isEmpty) {
    throw DomainClientError(
      'X-Session-Key 凭据不能为空白。',
      TkwfErrorCodes.invalidArgument,
    );
  }
  if (rawBearer.isNotEmpty && bearerToken.isEmpty) {
    throw DomainClientError(
      'Authorization Bearer 凭据不能为空白。',
      TkwfErrorCodes.invalidArgument,
    );
  }
  if (sessionKey.isNotEmpty && bearerToken.isNotEmpty) {
    throw DomainClientError(
      'X-Session-Key 与 Authorization Bearer 互斥，不能同时提供。',
      TkwfErrorCodes.invalidArgument,
    );
  }
  final headers = <String, String>{'Content-Type': 'application/json'};
  if (sessionKey.isNotEmpty) {
    headers['X-Session-Key'] = sessionKey;
  }
  if (bearerToken.isNotEmpty) {
    headers['Authorization'] = 'Bearer $bearerToken';
  }
  return headers;
}

/// Resolves one GraphQL variable declaration type.
///
/// Explicit [variableTypes] always win. Without an explicit type, only pure
/// scalar values (and lists of scalars) are inferred; `null` and object/Map
/// shapes fail loud as `INVALID_ARGUMENT` instead of guessing `String!`/`JSON`.
String _resolveVariableType(
  String name,
  Object? value,
  String? explicit,
) {
  final trimmed = explicit?.trim() ?? '';
  if (trimmed.isNotEmpty) return trimmed;
  if (value == null) {
    throw DomainClientError(
      'Cannot infer GraphQL type for null variable "\$$name"; '
      'provide variableTypes.',
      TkwfErrorCodes.invalidArgument,
    );
  }
  if (value is Map) {
    throw DomainClientError(
      'Cannot infer GraphQL type for object variable "\$$name"; '
      'provide variableTypes.',
      TkwfErrorCodes.invalidArgument,
    );
  }
  if (value is List) {
    for (final item in value) {
      if (item == null || item is Map) {
        throw DomainClientError(
          'Cannot infer GraphQL type for list variable "\$$name" containing '
          '${item == null ? 'null' : 'object'} entries; provide variableTypes.',
          TkwfErrorCodes.invalidArgument,
        );
      }
      if (item is List) {
        throw DomainClientError(
          'Cannot infer GraphQL type for nested list variable "\$$name"; '
          'provide variableTypes.',
          TkwfErrorCodes.invalidArgument,
        );
      }
    }
  }
  return inferGraphQLType(value);
}

/// Infers a GraphQL variable type for untyped pure-scalar Dart values.
///
/// Runtime fallback only; used by [GraphQLTransport] when no explicit
/// `variableTypes` entry was supplied for a scalar value. Null/object shapes
/// are rejected before reaching this helper.
String inferGraphQLType(Object? value) {
  if (value == null) return 'String!';
  if (value is bool) return 'Boolean!';
  if (value is int) return 'Int!';
  if (value is double) {
    if (value.isFinite && value == value.truncateToDouble()) return 'Int!';
    return 'Float!';
  }
  if (value is List) {
    return '[${inferGraphQLType(value.isEmpty ? null : value.first)}]';
  }
  if (value is Map) return 'JSON';
  if (value is String) return 'String!';
  return 'String!';
}
