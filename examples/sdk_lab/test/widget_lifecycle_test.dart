import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sdk_lab/app.dart';
import 'package:sdk_lab/lab/lab_host.dart';
import 'package:sdk_lab/lab/lab_scenario.dart';

Future<void> _pumpApp(WidgetTester tester, LabHostBundle bundle) async {
  await tester.pumpWidget(SdkLabApp(bundle: bundle));
  await tester.pumpAndSettle();
}

Future<void> _login(WidgetTester tester) async {
  await tester.enterText(find.byKey(const Key('login-username')), 'admin');
  await tester.enterText(find.byKey(const Key('login-password')), 'pw');
  await tester.tap(find.byKey(const Key('login-submit')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('[C8] guard redirects on login and on session expiry',
      (tester) async {
    final bundle = LabHostFactory.wire(useSecureLogin: false);
    addTearDown(bundle.dispose);
    await bundle.host.bootstrap();
    await _pumpApp(tester, bundle);

    expect(find.byKey(const Key('login-submit')), findsOneWidget);
    await _login(tester);
    expect(find.byKey(const Key('home-auth-state')), findsOneWidget);

    await tester.tap(find.byKey(const Key('nav-query')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('query-result')), findsOneWidget);

    bundle.backend.setScenario(LabScenario.authRequired401);
    await tester.tap(find.byKey(const Key('query-page1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('login-submit')), findsOneWidget);
    expect(bundle.host.isAuthenticated, isFalse);
  });

  testWidgets('[C8] 429 countdown is cancelled when the page is disposed',
      (tester) async {
    final bundle = LabHostFactory.wire(useSecureLogin: false);
    addTearDown(bundle.dispose);
    await bundle.host.bootstrap();
    await _pumpApp(tester, bundle);
    await _login(tester);

    await tester.tap(find.byKey(const Key('nav-errors')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('error-429')));
    // Do NOT pumpAndSettle here: the periodic countdown timer would be
    // fast-forwarded to completion before we can assert its ticks.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 10));
    expect(find.text('retry in 2 s'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('retry in 1 s'), findsOneWidget);

    await tester.tap(find.byKey(const Key('page-home')));
    await tester.pumpAndSettle();
    // If the countdown timer leaked, flutter_test reports a pending timer.
    expect(find.byKey(const Key('home-auth-state')), findsOneWidget);
  });

  testWidgets('[C8] multiple pages share one host and navigate back home',
      (tester) async {
    final bundle = LabHostFactory.mock(useSecureLogin: false);
    addTearDown(bundle.dispose);
    await bundle.host.bootstrap();
    await _pumpApp(tester, bundle);
    await _login(tester);

    for (final key in <String>[
      'nav-request',
      'nav-query',
      'nav-errors',
      'nav-storage'
    ]) {
      await tester.tap(find.byKey(Key(key)));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('page-home')));
      await tester.pumpAndSettle();
    }
    expect(bundle.host.isAuthenticated, isTrue);
    expect(find.byKey(const Key('home-auth-state')), findsOneWidget);
  });
}
