import 'cancel.dart';
import 'tenant.dart';

/// GraphQL operation kind.
enum TkwfOperationKind { query, mutation }

/// v4.10.173: unified per-call options (ADR158).
///
/// Logical cross-SDK options: `cancelToken` / `timeoutMs` / `tenantId` /
/// `idempotencyKey`. Dart models the three-state tenant override with the existing
/// sealed [TenantScopeValue]: `null`/`TenantInherit` = inherit (call > Zone >
/// provider > static), `TenantSuppress` or blank `TenantSpecific` = suppress,
/// `TenantSpecific(id)` = send trimmed id.
class TkwfCallOptions {
  const TkwfCallOptions({
    this.cancelToken,
    this.timeoutMs,
    this.tenantId,
    this.idempotencyKey,
  });

  final TkwfCancelToken? cancelToken;
  final int? timeoutMs;
  final TenantScopeValue? tenantId;

  /// Retry eligibility only (mutations with retryMutations=true); does NOT add
  /// a wire variable. Server-side dedup still requires variables + [IdempotentFilter].
  final String? idempotencyKey;
}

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
    this.callOptions,
  });

  final String field;
  final TkwfOperationKind kind;
  final Map<String, dynamic>? variables;
  final Map<String, String>? variableTypes;
  final String? selection;
  final String? sessionKey;
  final String? bearerToken;

  /// v4.10.173: single source of per-call options (no separate `cancel` field).
  final TkwfCallOptions? callOptions;

  TkwfRequest withAuth({String? sessionKey, String? bearerToken}) {
    return TkwfRequest(
      field: field,
      kind: kind,
      variables: variables,
      variableTypes: variableTypes,
      selection: selection,
      sessionKey: sessionKey ?? this.sessionKey,
      bearerToken: bearerToken ?? this.bearerToken,
      callOptions: callOptions,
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
