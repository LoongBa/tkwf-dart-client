import 'dart:async';

import 'error.dart';
import 'request.dart';
import 'transport.dart';

/// Handler for [TkwfMockTransport]: receives the request and returns the full
/// GraphQL JSON body (`{'data': {...}}`), or throws a [DomainClientError].
typedef TkwfMockHandler = FutureOr<Map<String, dynamic>> Function(
  TkwfRequest request,
);

/// In-memory transport for tests, previews and widget tests.
///
/// It implements [TkwfRawGraphQLTransport] so QueryBuilder execution can be
/// driven without a backend. For raw GraphQL requests the handler receives a
/// [TkwfRequest] with `field == 'raw'` and `variables['query']` holding the
/// compiled document.
class TkwfMockTransport extends TkwfTransport
    implements TkwfRawGraphQLTransport {
  TkwfMockTransport(this.handler);

  final TkwfMockHandler handler;

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) async {
    request.callOptions?.cancelToken?.throwIfCancelled();
    final result = await handler(request);
    return result;
  }

  @override
  Future<Map<String, dynamic>> executeRawGraphQL(
    String query, {
    String? sessionKey,
    String? bearerToken,
    TkwfCallOptions? options,
  }) async {
    options?.cancelToken?.throwIfCancelled();
    final request = TkwfRequest(
      field: 'raw',
      kind: TkwfOperationKind.query,
      variables: {'query': query},
      sessionKey: sessionKey,
      bearerToken: bearerToken,
      callOptions: options,
    );
    final result = await handler(request);
    return result;
  }
}

/// In-memory transport alias used by the guide (`MockTransport(...)`).
typedef MockTransport = TkwfMockTransport;

/// Convenience helper to build a failing mock response.
Never tkwfMockError(String message, String code, {int? httpStatus}) {
  throw DomainClientError(message, code, httpStatus: httpStatus);
}
