import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

import 'lab/lab_host.dart';
import 'pages/auth_page.dart';
import 'pages/error_event_page.dart';
import 'pages/home_page.dart';
import 'pages/query_page.dart';
import 'pages/request_page.dart';
import 'pages/storage_page.dart';

/// SDK lab demo app: login guard, generated contract calls and error surfaces.
class SdkLabApp extends StatefulWidget {
  const SdkLabApp({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<SdkLabApp> createState() => _SdkLabAppState();
}

class _SdkLabAppState extends State<SdkLabApp> {
  late final TkwfAuthNotifier _notifier;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _notifier = TkwfAuthNotifier(widget.bundle.host);
    _router = GoRouter(
      initialLocation: '/',
      refreshListenable: _notifier,
      redirect: (context, state) {
        final authenticated = widget.bundle.host.isAuthenticated;
        final atLogin = state.matchedLocation == '/login';
        if (!authenticated && !atLogin) return '/login';
        if (authenticated && atLogin) return '/';
        return null;
      },
      routes: <RouteBase>[
        GoRoute(
          path: '/login',
          builder: (context, state) => AuthPage(bundle: widget.bundle),
        ),
        GoRoute(
          path: '/',
          builder: (context, state) => HomePage(bundle: widget.bundle),
        ),
        GoRoute(
          path: '/request',
          builder: (context, state) => RequestPage(bundle: widget.bundle),
        ),
        GoRoute(
          path: '/query',
          builder: (context, state) => QueryPage(bundle: widget.bundle),
        ),
        GoRoute(
          path: '/errors',
          builder: (context, state) => ErrorEventPage(bundle: widget.bundle),
        ),
        GoRoute(
          path: '/storage',
          builder: (context, state) => StoragePage(bundle: widget.bundle),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _notifier.dispose();
    unawaited(widget.bundle.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SDK Lab',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF00695C)),
      routerConfig: _router,
    );
  }
}
