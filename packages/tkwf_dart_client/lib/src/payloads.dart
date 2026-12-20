/// Runtime payload models for built-in authentication operations.
///
/// They mirror ts-client `LoginPayload` / `ChallengeResponse` /
/// `RegisterResult` / `PingResult` wire fields. Generated contract models in
/// `lib/contract/models.g.dart` cover all schema types separately, so runtime
/// classes are prefixed with `Tkwf` to keep the public barrel unambiguous.
class TkwfLoginPayload {
  const TkwfLoginPayload({
    required this.success,
    this.userName,
    this.displayName,
    this.sessionKey,
    this.accessToken,
    this.refreshToken,
    this.expiresAt,
    this.deviceId,
    this.extensions,
  });

  final bool success;
  final String? userName;
  final String? displayName;
  final String? sessionKey;
  final String? accessToken;
  final String? refreshToken;
  final String? expiresAt;
  final String? deviceId;
  final Object? extensions;

  factory TkwfLoginPayload.fromJson(Map<String, dynamic> json) {
    return TkwfLoginPayload(
      success: json['success'] is bool ? json['success'] as bool : false,
      userName: json['userName'] is String ? json['userName'] as String : null,
      displayName:
          json['displayName'] is String ? json['displayName'] as String : null,
      sessionKey:
          json['sessionKey'] is String ? json['sessionKey'] as String : null,
      accessToken:
          json['accessToken'] is String ? json['accessToken'] as String : null,
      refreshToken: json['refreshToken'] is String
          ? json['refreshToken'] as String
          : null,
      expiresAt:
          json['expiresAt'] is String ? json['expiresAt'] as String : null,
      deviceId: json['deviceId'] is String ? json['deviceId'] as String : null,
      extensions: json['extensions'],
    );
  }
}

class TkwfChallengeResponse {
  const TkwfChallengeResponse({
    required this.challengeToken,
    required this.salt,
    required this.iterations,
  });

  final String challengeToken;
  final String salt;
  final int iterations;

  factory TkwfChallengeResponse.fromJson(Map<String, dynamic> json) {
    final iterations = json['iterations'];
    return TkwfChallengeResponse(
      challengeToken: json['challengeToken'] is String
          ? json['challengeToken'] as String
          : '',
      salt: json['salt'] is String ? json['salt'] as String : '',
      iterations: iterations is num ? iterations.toInt() : 0,
    );
  }
}

class TkwfRegisterResult {
  const TkwfRegisterResult({required this.success, this.message});

  final bool success;
  final String? message;

  factory TkwfRegisterResult.fromJson(Map<String, dynamic> json) {
    return TkwfRegisterResult(
      success: json['success'] is bool ? json['success'] as bool : false,
      message: json['message'] is String ? json['message'] as String : null,
    );
  }
}

class TkwfPingResult {
  const TkwfPingResult({
    required this.success,
    required this.isAuthenticated,
    this.userName,
    this.sessionKey,
  });

  final bool success;
  final bool isAuthenticated;
  final String? userName;
  final String? sessionKey;

  factory TkwfPingResult.fromJson(Map<String, dynamic> json) {
    return TkwfPingResult(
      success: json['success'] is bool ? json['success'] as bool : false,
      isAuthenticated: json['isAuthenticated'] is bool
          ? json['isAuthenticated'] as bool
          : false,
      userName: json['userName'] is String ? json['userName'] as String : null,
      sessionKey:
          json['sessionKey'] is String ? json['sessionKey'] as String : null,
    );
  }
}
