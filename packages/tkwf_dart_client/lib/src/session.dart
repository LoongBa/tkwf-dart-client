import 'dart:convert';

/// External IdP JWT session (mutually exclusive with sessionKey session).
class ExternalSession {
  const ExternalSession({
    required this.accessToken,
    required this.refreshToken,
    this.expiresAt,
  });

  final String accessToken;
  final String refreshToken;

  /// Expiry as epoch milliseconds (0/absent = unknown).
  final int? expiresAt;

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'refreshToken': refreshToken,
        if (expiresAt != null) 'expiresAt': expiresAt,
      };

  static ExternalSession? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final accessToken = raw['accessToken'];
    if (accessToken is! String || accessToken.isEmpty) return null;
    final refresh = raw['refreshToken'];
    final expires = raw['expiresAt'];
    return ExternalSession(
      accessToken: accessToken,
      refreshToken: refresh is String ? refresh : '',
      expiresAt: expires is num ? expires.toInt() : null,
    );
  }
}

/// In-memory session snapshot. At most one of [sessionKey] and [externalSession]
/// is non-null (mutual exclusion invariant).
class TkwfSession {
  const TkwfSession({
    this.sessionKey,
    this.userName,
    this.displayName,
    this.externalSession,
  }) : assert(
          (sessionKey == null) || (externalSession == null),
          'sessionKey and externalSession are mutually exclusive',
        );

  final String? sessionKey;
  final String? userName;
  final String? displayName;
  final ExternalSession? externalSession;

  bool get isAuthenticated =>
      (sessionKey != null && sessionKey!.isNotEmpty) || externalSession != null;

  bool get isExternalJwt => externalSession != null;

  TkwfSession copyWith({
    String? sessionKey,
    String? userName,
    String? displayName,
    ExternalSession? externalSession,
    bool clearSessionKey = false,
    bool clearExternal = false,
  }) {
    return TkwfSession(
      sessionKey: clearSessionKey ? null : (sessionKey ?? this.sessionKey),
      userName: userName ?? this.userName,
      displayName: displayName ?? this.displayName,
      externalSession:
          clearExternal ? null : (externalSession ?? this.externalSession),
    );
  }

  Map<String, dynamic> toJson() => {
        'sessionKey': sessionKey,
        'userName': sessionKey != null ? userName : null,
        'displayName': sessionKey != null ? displayName : null,
        'externalSession': externalSession?.toJson(),
      };

  /// Parses persisted JSON. Returns `null` if the payload is valid JSON but
  /// carries no usable session; throws [FormatException] on malformed data.
  static TkwfSession? fromJsonString(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map) {
      throw const FormatException('Session JSON is not an object');
    }
    final json = Map<String, dynamic>.from(decoded);
    final sessionKey = json['sessionKey'];
    final external = ExternalSession.fromJson(json['externalSession']);
    if (sessionKey is String && sessionKey.isNotEmpty) {
      if (external != null) {
        throw const FormatException(
          'Session contains both sessionKey and externalSession',
        );
      }
      return TkwfSession(
        sessionKey: sessionKey,
        userName:
            json['userName'] is String ? json['userName'] as String : null,
        displayName: json['displayName'] is String
            ? json['displayName'] as String
            : null,
      );
    }
    if (external != null) {
      return TkwfSession(externalSession: external);
    }
    return null;
  }
}
