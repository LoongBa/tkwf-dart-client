import 'error.dart';
import 'query_builder_base.dart' show QueryBuilderBase;
import 'request.dart';
import 'transport.dart';

/// Runtime callbacks a [TkwfContext] needs from its owning host/user.
abstract class TkwfContextDelegate {
  /// Primary transport (GraphQL by default, or injected/custom).
  TkwfTransport get transport;

  /// Resolves the *current* auth credentials on every call (never cached).
  ({String? sessionKey, String? bearerToken}) resolveAuth();

  /// Routes an error through `handleError` (cleanup + notifications) before
  /// the caller rethrows. Implementations must not swallow the error.
  Future<void> dispatchError(Object error);
}

/// Per-call execution context handed to generated services and query builders.
class TkwfContext {
  TkwfContext(this._delegate);

  final TkwfContextDelegate _delegate;

  TkwfTransport get transport => _delegate.transport;

  /// Executes one operation through the transport, injecting the current
  /// session credentials and routing failures through `handleError`.
  Future<Map<String, dynamic>> executeRequest(TkwfRequest request) async {
    final auth = _delegate.resolveAuth();
    final effective = request.withAuth(
      sessionKey: request.sessionKey ?? auth.sessionKey,
      bearerToken: request.bearerToken ?? auth.bearerToken,
    );
    try {
      return await _delegate.transport.execute(effective);
    } catch (err) {
      await _delegate.dispatchError(err);
      rethrow;
    }
  }

  /// Executes a raw GraphQL document (QueryBuilder). Requires the primary
  /// transport to expose the [TkwfRawGraphQLTransport] capability.
  Future<Map<String, dynamic>> executeRawGraphQL(
    String query, {
    TkwfCallOptions? options,
  }) async {
    final tx = _delegate.transport;
    if (tx is! TkwfRawGraphQLTransport) {
      throw DomainClientError(
        'Transport ${tx.runtimeType} does not support raw GraphQL execution.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    final auth = _delegate.resolveAuth();
    try {
      return await tx.executeRawGraphQL(
        query,
        sessionKey: auth.sessionKey,
        bearerToken: auth.bearerToken,
        options: options,
      );
    } catch (err) {
      await _delegate.dispatchError(err);
      rethrow;
    }
  }

  /// Routes a local decode/shape failure (already normalised to
  /// [DomainClientError]) through `handleError` before the caller rethrows.
  Future<void> dispatchError(Object error) => _delegate.dispatchError(error);
}

/// Base class for generated service facades (`AuthService`, etc.).
abstract class TkwfService {
  TkwfService(this.context);

  final TkwfContext context;

  /// Calls a schema operation and decodes the operation field result.
  Future<T> callOperation<T>(
    TkwfOperation operation, {
    Map<String, dynamic>? variables,
    required T Function(Object? data) decode,
    TkwfCallOptions? options,
  }) async {
    final request = TkwfRequest(
      field: operation.field,
      kind: operation.kind,
      variables: variables,
      variableTypes: operation.variableTypes,
      selection: operation.selection,
      callOptions: options,
    );
    final body = await context.executeRequest(request);
    try {
      // v4.10.188 (C-1 / R1 M-4): raw-result transports (REST) return the flat DTO directly.
      if (context.transport is TkwfRawResultTransport) {
        return decode(body);
      }
      return decodeOperationField<T>(body, operation.field, decode);
    } on DomainClientError catch (err) {
      await context.dispatchError(err);
      rethrow;
    } catch (err) {
      final wrapped = DomainClientError(
        'Invalid "${operation.field}" response: '
        '${err is FormatException ? err.message : err}',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
      await context.dispatchError(wrapped);
      throw wrapped;
    }
  }
}

/// Extracts `data[field]` from a GraphQL response body and decodes it.
T decodeOperationField<T>(
  Map<String, dynamic> body,
  String field,
  T Function(Object? data) decode,
) {
  final data = body['data'];
  if (data is Map) {
    if (data.containsKey(field)) return decode(data[field]);
    throw DomainClientError(
      'GraphQL response is missing field "$field".',
      TkwfErrorCodes.invalidArgument,
    );
  }
  throw DomainClientError(
    'Malformed GraphQL response: missing "data" object.',
    TkwfErrorCodes.invalidArgument,
  );
}

typedef TkwfServiceFactory = TkwfService Function(TkwfContext context);
typedef TkwfQueryBuilderFactory = QueryBuilderBase Function(
    TkwfContext context);

/// Generated registry (`registry.g.dart`) consumed by `DomainClientUser`.
///
/// Lookups are keyed by Dart [Type]; missing entries fail loud.
class TkwfContracts {
  TkwfContracts({
    required Map<Type, TkwfServiceFactory> services,
    required Map<Type, TkwfQueryBuilderFactory> queryBuilders,
    List<String> clientErrorCodes = const [],
  })  : services = Map.unmodifiable(services),
        queryBuilders = Map.unmodifiable(queryBuilders),
        clientErrorCodes = List.unmodifiable(clientErrorCodes);

  final Map<Type, TkwfServiceFactory> services;
  final Map<Type, TkwfQueryBuilderFactory> queryBuilders;
  final List<String> clientErrorCodes;

  TkwfService createService(Type serviceType, TkwfContext context) {
    final factory = services[serviceType];
    if (factory == null) {
      throw DomainClientError(
        'Service $serviceType is not registered in TkwfContracts.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    return factory(context);
  }

  QueryBuilderBase<T> createQueryBuilder<T>(TkwfContext context) {
    final factory = queryBuilders[T];
    if (factory == null) {
      throw DomainClientError(
        'QueryBuilder for $T is not registered in TkwfContracts.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    return factory(context) as QueryBuilderBase<T>;
  }
}
