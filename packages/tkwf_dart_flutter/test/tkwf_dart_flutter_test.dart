import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

TkwfHost _buildHost({TkwfTransport? transport}) {
  return TkwfHost.init(
    storageKey: 'session',
    contracts: TkwfContracts(services: const {}, queryBuilders: const {}),
    options: TkwfOptions(
      storage: InMemoryStorage(),
      useSecureLogin: false,
      transport: transport ??
          TkwfMockTransport((_) async => {
                'data': {
                  'loginByPassword': {
                    'success': true,
                    'userName': 'admin',
                    'displayName': 'Admin',
                    'sessionKey': 'sk_1',
                  }
                }
              }),
    ),
  );
}

void main() {
  group('TkwfScope', () {
    testWidgets('of/maybeOf resolve the host from the widget tree',
        (tester) async {
      final host = _buildHost();
      TkwfHost? observed;
      TkwfHost? observedMaybe;
      await tester.pumpWidget(
        TkwfScope(
          host: host,
          child: Builder(
            builder: (context) {
              observed = TkwfScope.of(context);
              observedMaybe = TkwfScope.maybeOf(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(observed, same(host));
      expect(observedMaybe, same(host));

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            expect(TkwfScope.maybeOf(context), isNull);
            expect(
              () => TkwfScope.of(context),
              throwsA(isA<FlutterError>()),
            );
            return const SizedBox.shrink();
          },
        ),
      );
      await host.dispose();
    });

    test('updateShouldNotify notifies dependents when host changes only', () {
      final hostA = _buildHost();
      final hostB = _buildHost();
      final scopeA = TkwfScope(host: hostA, child: const SizedBox.shrink());
      final scopeASameHost =
          TkwfScope(host: hostA, child: const SizedBox.shrink());
      final scopeB = TkwfScope(host: hostB, child: const SizedBox.shrink());
      expect(scopeA.updateShouldNotify(scopeASameHost), isFalse);
      expect(scopeA.updateShouldNotify(scopeB), isTrue);
    });

    test('runWithTenant delegates to the Zone tenant scope', () async {
      final host = _buildHost();
      final specific = TkwfScope.runWithTenant(host, ' tenant-1 ', () {
        return TkwfTenantScope.current();
      });
      expect(specific, isA<TenantSpecific>());
      expect((specific as TenantSpecific).id, 'tenant-1');

      final suppressed = await TkwfScope.runWithTenant(host, null, () async {
        return TkwfTenantScope.current();
      });
      expect(suppressed, isA<TenantSuppress>());

      final reInherited = await TkwfScope.runWithTenantValue(
        host,
        const TenantInherit(),
        () async => TkwfTenantScope.current(),
      );
      expect(reInherited, isA<TenantInherit>());

      final nestedInherit = TkwfScope.runWithTenantValue(
        host,
        const TenantSuppress(),
        () => TkwfScope.runWithTenantValue(
          host,
          const TenantInherit(),
          () => TkwfScope.runWithTenant(host, 'nested', () {
            return TkwfTenantScope.current();
          }),
        ),
      );
      expect((nestedInherit as TenantSpecific).id, 'nested');
      await host.dispose();
    });
  });

  group('TkwfAuthNotifier', () {
    testWidgets('bridges host.authChanges and notifies listeners',
        (tester) async {
      final host = _buildHost();
      final notifier = TkwfAuthNotifier(host);
      expect(notifier.authState, isA<TkwfAuthUninitialized>());
      expect(notifier.isAuthenticated, isFalse);

      final states = <TkwfAuthState>[];
      var notifications = 0;
      notifier.addListener(() {
        notifications++;
        states.add(notifier.authState);
      });

      await host.bootstrap();
      await tester.pump();
      expect(host.authState, isA<TkwfAuthUnauthenticated>());
      expect(notifier.authState, isA<TkwfAuthUnauthenticated>());
      expect(notifications, greaterThanOrEqualTo(1));

      final login = await host.guest.loginByPassword('admin', 'pw');
      await tester.pump();
      expect(login.success, isTrue);
      expect(notifier.isAuthenticated, isTrue);
      expect(notifier.authState.sessionKey, 'sk_1');
      expect(states.last, isA<TkwfSessionKeyAuth>());

      final countBeforeLogout = notifications;
      await host.user.logout();
      await tester.pump();
      expect(notifier.isAuthenticated, isFalse);
      expect(notifications, greaterThan(countBeforeLogout));

      notifier.dispose();
      final afterDispose = notifications;
      await host.dispose();
      expect(notifications, afterDispose);
    });

    testWidgets('notifies when session expiry clears an authenticated session',
        (tester) async {
      final host = _buildHost();
      await host.bootstrap();
      await host.guest.loginByPassword('admin', 'pw');
      final notifier = TkwfAuthNotifier(host);
      expect(notifier.isAuthenticated, isTrue);
      var notified = 0;
      notifier.addListener(() => notified++);

      await host.dispatchError(
        DomainClientError('expired', TkwfErrorCodes.authExpired),
      );
      await tester.pump();
      expect(notified, 1);
      expect(notifier.isAuthenticated, isFalse);
      expect(notifier.authState, isA<TkwfAuthUnauthenticated>());
      notifier.dispose();
      await host.dispose();
    });
  });
}
