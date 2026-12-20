import 'session.dart';

/// Immutable authentication state snapshot exposed by `TkwfHost.authState`.
sealed class TkwfAuthState {
  const TkwfAuthState();

  /// Whether a usable session (sessionKey or external JWT) is present.
  bool get isAuthenticated => false;

  bool get isExternalJwt => false;

  String? get sessionKey => null;

  ExternalSession? get externalSession => null;

  String? get userName => null;

  String? get displayName => null;
}

/// Host constructed, [TkwfHost.bootstrap] not called yet.
final class TkwfAuthUninitialized extends TkwfAuthState {
  const TkwfAuthUninitialized();

  @override
  bool operator ==(Object other) => other is TkwfAuthUninitialized;

  @override
  int get hashCode => (TkwfAuthUninitialized).hashCode;

  @override
  String toString() => 'TkwfAuthState.uninitialized';
}

/// [TkwfHost.bootstrap] is reading persisted storage.
final class TkwfAuthRestoring extends TkwfAuthState {
  const TkwfAuthRestoring();

  @override
  bool operator ==(Object other) => other is TkwfAuthRestoring;

  @override
  int get hashCode => (TkwfAuthRestoring).hashCode;

  @override
  String toString() => 'TkwfAuthState.restoring';
}

/// No session (bootstrap found none, logout, or session expired).
final class TkwfAuthUnauthenticated extends TkwfAuthState {
  const TkwfAuthUnauthenticated();

  @override
  bool operator ==(Object other) => other is TkwfAuthUnauthenticated;

  @override
  int get hashCode => (TkwfAuthUnauthenticated).hashCode;

  @override
  String toString() => 'TkwfAuthState.unauthenticated';
}

/// Authenticated via GraphQL `sessionKey`.
final class TkwfSessionKeyAuth extends TkwfAuthState {
  const TkwfSessionKeyAuth({
    required this.sessionKey,
    this.userName,
    this.displayName,
  });

  @override
  final String sessionKey;

  @override
  final String? userName;

  @override
  final String? displayName;

  @override
  bool get isAuthenticated => true;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TkwfSessionKeyAuth &&
          other.sessionKey == sessionKey &&
          other.userName == userName &&
          other.displayName == displayName;

  @override
  int get hashCode => Object.hash(sessionKey, userName, displayName);

  @override
  String toString() => 'TkwfAuthState.authenticated(sessionKey)';
}

/// Authenticated via external IdP JWT session.
final class TkwfExternalJwtAuth extends TkwfAuthState {
  const TkwfExternalJwtAuth(this.externalSession);

  @override
  final ExternalSession externalSession;

  @override
  bool get isAuthenticated => true;

  @override
  bool get isExternalJwt => true;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TkwfExternalJwtAuth &&
          other.externalSession.accessToken == externalSession.accessToken &&
          other.externalSession.refreshToken == externalSession.refreshToken &&
          other.externalSession.expiresAt == externalSession.expiresAt;

  @override
  int get hashCode => Object.hash(externalSession.accessToken,
      externalSession.refreshToken, externalSession.expiresAt);

  @override
  String toString() => 'TkwfAuthState.authenticated(externalJwt)';
}
