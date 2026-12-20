/// TKWF Dart/Flutter client SDK (runtime).
///
/// Pure Dart runtime; generated contract models/services live under
/// `lib/contract/` (`tkwf_contract.g.dart` barrel) and are produced by
/// `dart run tkwf_dart_client:codegen`.
library;

export 'src/auth_state.dart';
export 'src/base_http_transport.dart' show BaseHttpTransport, ParsedErrorMeta;
export 'src/cancel.dart';
export 'src/contracts.dart';
export 'src/crypto.dart';
export 'src/decode.dart';
export 'src/domain_client_user.dart';
export 'src/error.dart';
export 'src/event.dart';
export 'src/generated/server_error_codes.g.dart';
export 'src/graphql_transport.dart';
export 'src/host.dart';
export 'src/mock_transport.dart';
export 'src/payloads.dart';
export 'src/query_builder_base.dart';
export 'src/query_builder_types.dart';
export 'src/request.dart';
export 'src/rest_transport.dart';
export 'src/session.dart';
export 'src/storage.dart';
export 'src/tenant.dart';
export 'src/transport.dart';
