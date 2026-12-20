import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

import 'pages/login_page.dart';
import 'pages/users_page.dart';

/// Root widget: `MaterialApp.router` with a GoRouter guard driven by
/// [TkwfAuthNotifier] (`refreshListenable` over `host.authChanges`).
class MerchantApp extends StatefulWidget {
  const MerchantApp({super.key, required this.host});

  final TkwfHost host;

  @override
  State<MerchantApp> createState() => _MerchantAppState();
}

class _MerchantAppState extends State<MerchantApp> {
  late final TkwfAuthNotifier _authNotifier;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authNotifier = TkwfAuthNotifier(widget.host);
    _router = GoRouter(
      initialLocation: '/users',
      refreshListenable: _authNotifier,
      redirect: (context, state) {
        final signedIn = _authNotifier.isAuthenticated;
        final atLogin = state.matchedLocation == '/login';
        if (!signedIn) return atLogin ? null : '/login';
        if (atLogin) return '/users';
        return null;
      },
      routes: <RouteBase>[
        GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
        GoRoute(path: '/users', builder: (_, __) => const UsersPage()),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _authNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TKWF Dart/Flutter Merchant Demo',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      routerConfig: _router,
    );
  }
}
