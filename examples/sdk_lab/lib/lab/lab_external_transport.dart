import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// In-memory external-login channel (JWT) used by auth scenarios.
class LabExternalTransport extends TkwfTransport
    implements TkwfExternalLoginTransport {
  LabExternalTransport({
    ExternalLoginResult? loginResult,
    ExternalLoginResult? refreshResult,
  })  : loginResult =
            loginResult ?? _defaultResult('lab-access', 'lab-refresh'),
        refreshResult =
            refreshResult ?? _defaultResult('lab-access-2', 'lab-refresh-2');

  ExternalLoginResult loginResult;
  ExternalLoginResult refreshResult;
  Object? loginError;
  Object? refreshError;
  int loginCalls = 0;
  int refreshCalls = 0;

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) async {
    return <String, dynamic>{'data': <String, dynamic>{}};
  }

  @override
  Future<ExternalLoginResult> loginByExternal({
    required String channelType,
    required Map<String, String> parameters,
    TkwfCallOptions? options,
  }) async {
    loginCalls++;
    final error = loginError;
    if (error != null) throw error;
    return loginResult;
  }

  @override
  Future<ExternalLoginResult> refreshToken({
    required String refreshToken,
    TkwfCallOptions? options,
  }) async {
    refreshCalls++;
    final error = refreshError;
    if (error != null) throw error;
    return refreshResult;
  }

  static ExternalLoginResult _defaultResult(String access, String refresh) {
    return ExternalLoginResult(
      accessToken: access,
      refreshToken: refresh,
      tokenType: 'Bearer',
      expiresIn: 3600,
    );
  }
}
