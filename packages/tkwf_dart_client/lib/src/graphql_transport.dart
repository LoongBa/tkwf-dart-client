import 'dart:convert';

import 'base_http_transport.dart';
import 'cancel.dart';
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
        : '(${varNames.map((v) => '\$$v: ${variableTypes?[v] ?? inferGraphQLType(variables![v])}').join(', ')})';
    final varPass = varNames.isEmpty
        ? ''
        : '(${varNames.map((v) => '$v: \$$v').join(', ')})';
    final selection = request.selection;
    final sel =
        (selection != null && selection.isNotEmpty) ? ' { $selection }' : '';
    final document =
        '${request.kind.name}$varDecl { ${request.field}$varPass$sel }';

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (request.sessionKey != null && request.sessionKey!.isNotEmpty) {
      headers['X-Session-Key'] = request.sessionKey!;
    }
    if (request.bearerToken != null && request.bearerToken!.isNotEmpty) {
      headers['Authorization'] = 'Bearer ${request.bearerToken}';
    }

    final timestamp = DateTime.now().toUtc().toIso8601String();
    final ctx = RequestContext(
      field: request.field,
      type: request.kind,
      variables: variables,
      variableTypes: variableTypes,
      cancel: request.cancel,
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
    TkwfCancelToken? cancel,
  }) {
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (sessionKey != null && sessionKey.isNotEmpty) {
      headers['X-Session-Key'] = sessionKey;
    }
    if (bearerToken != null && bearerToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $bearerToken';
    }
    final timestamp = DateTime.now().toUtc().toIso8601String();
    final ctx = RequestContext(
      field: 'raw',
      type: TkwfOperationKind.query,
      cancel: cancel,
      timestamp: timestamp,
    );
    return executeHttp(
      (
        url: options.url,
        method: 'POST',
        headers: headers,
        body: jsonEncode({'query': query}),
      ),
      ctx,
    );
  }
}

/// Infers a GraphQL variable type for untyped Dart values.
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
