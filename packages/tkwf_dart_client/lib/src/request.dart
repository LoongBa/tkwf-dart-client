import 'cancel.dart';

/// GraphQL operation kind.
enum TkwfOperationKind { query, mutation }

/// A single RPC request handed to a [TkwfTransport].
class TkwfRequest {
  const TkwfRequest({
    required this.field,
    required this.kind,
    this.variables,
    this.variableTypes,
    this.selection,
    this.sessionKey,
    this.bearerToken,
    this.cancel,
  });

  final String field;
  final TkwfOperationKind kind;
  final Map<String, dynamic>? variables;
  final Map<String, String>? variableTypes;
  final String? selection;
  final String? sessionKey;
  final String? bearerToken;
  final TkwfCancelToken? cancel;

  TkwfRequest withAuth({String? sessionKey, String? bearerToken}) {
    return TkwfRequest(
      field: field,
      kind: kind,
      variables: variables,
      variableTypes: variableTypes,
      selection: selection,
      sessionKey: sessionKey ?? this.sessionKey,
      bearerToken: bearerToken ?? this.bearerToken,
      cancel: cancel,
    );
  }
}

/// Static metadata emitted in `operations.g.dart` for one schema operation.
class TkwfOperation {
  const TkwfOperation({
    required this.field,
    required this.kind,
    this.selection,
    this.variableTypes = const <String, String>{},
  });

  final String field;
  final TkwfOperationKind kind;
  final String? selection;
  final Map<String, String> variableTypes;
}

/// External IdP login result (wire 1:1 with server AuthCenter TokenResponse).
class ExternalLoginResult {
  const ExternalLoginResult({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
  });

  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;

  factory ExternalLoginResult.fromJson(Map<String, dynamic> json) {
    return ExternalLoginResult(
      accessToken:
          json['accessToken'] is String ? json['accessToken'] as String : '',
      refreshToken:
          json['refreshToken'] is String ? json['refreshToken'] as String : '',
      tokenType:
          json['tokenType'] is String ? json['tokenType'] as String : 'Bearer',
      expiresIn:
          json['expiresIn'] is num ? (json['expiresIn'] as num).toInt() : 0,
    );
  }
}

/// File payload for multipart upload (capability interface `TkwfUploadTransport`).
class TkwfUploadFile {
  const TkwfUploadFile({
    required this.filename,
    required this.bytes,
    this.contentType,
  });

  final String filename;
  final List<int> bytes;
  final String? contentType;
}
