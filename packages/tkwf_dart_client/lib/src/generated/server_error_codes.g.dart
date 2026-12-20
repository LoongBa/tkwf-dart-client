// GENERATED — DO NOT EDIT. sourceHash=sha256:2d3bf92d95b605d9a949fc8a72f9ac413b12dcd5ecff03c35e1eb1acf73442a4 generator=tkwf_dart_codegen v0.1.0 codeCount=16

/// Server error codes generated from `contracts/error-codes.json`.
///
/// Do not edit by hand; regenerate with:
/// `dart run tkwf_dart_client:codegen error-codes --input contracts/error-codes.json --out lib/src/generated/server_error_codes.g.dart`.
class TkwfServerErrorCodes {
  TkwfServerErrorCodes._();

  static const String authRequired = 'AUTH_REQUIRED';
  static const String authFailed = 'AUTH_FAILED';
  static const String forbidden = 'FORBIDDEN';
  static const String notFound = 'NOT_FOUND';
  static const String validationError = 'VALIDATION_ERROR';
  static const String conflict = 'CONFLICT';
  static const String domainError = 'DOMAIN_ERROR';
  static const String internalError = 'INTERNAL_ERROR';
  static const String networkError = 'NETWORK_ERROR';
  static const String domainInitError = 'DOMAIN_INIT_ERROR';
  static const String systemSetupRequired = 'SYSTEM_SETUP_REQUIRED';
  static const String infrastructureOffline = 'INFRASTRUCTURE_OFFLINE';
  static const String rateLimited = 'RATE_LIMITED';
  static const String invalidCredentials = 'INVALID_CREDENTIALS';
  static const String serviceNotConfigured = 'SERVICE_NOT_CONFIGURED';
  static const String upstreamServiceError = 'UPSTREAM_SERVICE_ERROR';

  /// All declared codes in declaration order (includes clientOnly).
  static const List<String> all = <String>[
    'AUTH_REQUIRED',
    'AUTH_FAILED',
    'FORBIDDEN',
    'NOT_FOUND',
    'VALIDATION_ERROR',
    'CONFLICT',
    'DOMAIN_ERROR',
    'INTERNAL_ERROR',
    'NETWORK_ERROR',
    'DOMAIN_INIT_ERROR',
    'SYSTEM_SETUP_REQUIRED',
    'INFRASTRUCTURE_OFFLINE',
    'RATE_LIMITED',
    'INVALID_CREDENTIALS',
    'SERVICE_NOT_CONFIGURED',
    'UPSTREAM_SERVICE_ERROR',
  ];

  /// Wire code → canonical code map (clientOnly entries excluded).
  static const Map<String, String> serverCodeMap = <String, String>{
    'AUTH_REQUIRED': 'AUTH_REQUIRED',
    'AUTH_FAILED': 'AUTH_FAILED',
    'FORBIDDEN': 'FORBIDDEN',
    'NOT_FOUND': 'NOT_FOUND',
    'VALIDATION_ERROR': 'VALIDATION_ERROR',
    'CONFLICT': 'CONFLICT',
    'DOMAIN_ERROR': 'DOMAIN_ERROR',
    'INTERNAL_ERROR': 'INTERNAL_ERROR',
    'DOMAIN_INIT_ERROR': 'DOMAIN_INIT_ERROR',
    'SYSTEM_SETUP_REQUIRED': 'SYSTEM_SETUP_REQUIRED',
    'INFRASTRUCTURE_OFFLINE': 'INFRASTRUCTURE_OFFLINE',
    'RATE_LIMITED': 'RATE_LIMITED',
    'INVALID_CREDENTIALS': 'INVALID_CREDENTIALS',
    'SERVICE_NOT_CONFIGURED': 'SERVICE_NOT_CONFIGURED',
    'UPSTREAM_SERVICE_ERROR': 'UPSTREAM_SERVICE_ERROR',
  };
}
