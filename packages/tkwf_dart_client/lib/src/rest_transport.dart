import 'base_http_transport.dart';
import 'error.dart';
import 'request.dart';

/// REST transport — S3 skeleton.
///
/// The authoritative REST route/binding execution (driven by IR `rest`
/// metadata), `uploadFile` and external-login/ticket capabilities are P2.
/// Until then every call fails loud instead of guessing routes or silently
/// falling back to GraphQL (P7).
class TkwfRestTransport extends BaseHttpTransport {
  TkwfRestTransport(
    super.options, {
    this.restPathPrefix = '/api',
    this.restUrlMap = const {},
    this.restExplicitBodyQueries = const {},
  });

  final String restPathPrefix;
  final Map<String, String> restUrlMap;
  final Set<String> restExplicitBodyQueries;

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) {
    throw DomainClientError(
      'REST transport is not available in this SDK slice '
      '(operation "${request.field}"). Configure transportType: '
      'TkwfTransportType.graphql or inject a custom TkwfTransport.',
      TkwfErrorCodes.invalidArgument,
    );
  }

  @override
  Map<String, dynamic> parseResponse(Object? json, int status) {
    throw DomainClientError(
      'REST transport is not available in this SDK slice.',
      TkwfErrorCodes.invalidArgument,
      httpStatus: status,
    );
  }
}
