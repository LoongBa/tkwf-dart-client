import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// [ChangeNotifier] bridge over [TkwfHost.authChanges].
///
/// Suitable as a GoRouter `refreshListenable` (or any Flutter listenable)
/// so route guards re-evaluate on login, logout and session expiry.
class TkwfAuthNotifier extends ChangeNotifier {
  TkwfAuthNotifier(this.host) : _authState = host.authState {
    _subscription = host.authChanges.listen(_onAuthState);
  }

  final TkwfHost host;
  StreamSubscription<TkwfAuthState>? _subscription;
  TkwfAuthState _authState;

  /// Latest observed authentication state (starts at `host.authState`).
  TkwfAuthState get authState => _authState;

  bool get isAuthenticated => _authState.isAuthenticated;

  void _onAuthState(TkwfAuthState state) {
    if (state == _authState) return;
    _authState = state;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    _subscription = null;
    super.dispose();
  }
}
