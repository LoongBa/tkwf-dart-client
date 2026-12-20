import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:merchant_app/app.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

import 'package:merchant_app/contract/tkwf_contract.g.dart';

Map<String, dynamic> _userJson(int id) => <String, dynamic>{
      'id': id,
      'uId': 'u-$id',
      'platformUserUId': '',
      'userName': 'user$id',
      'passwordHashed': '',
      'passwordSalt': '',
      'wxUnionId': '',
      'wxOpenId': '',
      'isWxBound': false,
      'nickName': 'Nick $id',
      'mobile': '',
      'email': '',
      'avatar': '',
      'gender': 'UNKNOWN',
      'birthdayDate': '1990-01-01T00:00:00Z',
      'age': 30,
      'description': '',
      'merchantUid': '',
      'department': '',
      'roles': '',
      'userStatus': 'NORMAL',
      'isLocked': id.isEven,
      'createTime': '2026-01-01T00:00:00Z',
      'updateTime': '2026-01-01T00:00:00Z',
      'lastLoginTime': '2026-01-01T00:00:00Z',
      'lastLoginIp': '',
      'isDeleted': false,
      'isFromPersistentSource': true,
    };

Map<String, dynamic> _storeJson({required int crossNightHour}) =>
    <String, dynamic>{
      'isFromPersistentSource': true,
      'id': 102,
      'uId': 'store-102',
      'name': 'Main Store',
      'isMainStore': true,
      'contactName': '',
      'contactPhone': '',
      'businessTime': '09:00-22:00',
      'crossNightHour': crossNightHour,
      'address': '',
      'createTime': '2026-01-01T00:00:00Z',
      'updateTime': '2026-01-01T00:00:00Z',
      'isDeleted': false,
    };

void main() {
  testWidgets(
    'GoRouter guard follows TkwfAuthNotifier: login -> paged users -> store mutation -> logout',
    (tester) async {
      final storage = InMemoryStorage();
      final users = <Map<String, dynamic>>[
        for (var id = 1; id <= 6; id++) _userJson(id),
      ];
      var storeHour = 10;
      final transport = TkwfMockTransport((request) async {
        switch (request.field) {
          case 'loginByPassword':
            return <String, dynamic>{
              'data': <String, dynamic>{
                'loginByPassword': <String, dynamic>{
                  'success': true,
                  'userName': 'admin',
                  'displayName': 'Admin',
                  'sessionKey': 'sk_widget',
                },
              },
            };
          case 'logout':
            return <String, dynamic>{
              'data': <String, dynamic>{
                'logout': <String, dynamic>{'success': true},
              },
            };
          case 'listStores':
            return <String, dynamic>{
              'data': <String, dynamic>{
                'listStores': <String, dynamic>{
                  'items': <Map<String, dynamic>>[
                    _storeJson(crossNightHour: storeHour),
                  ],
                  'page': 1,
                  'pageSize': 1,
                  'total': 1,
                },
              },
            };
          case 'updateStore':
            storeHour = request.variables?['crossNightHour'] as int;
            return <String, dynamic>{
              'data': <String, dynamic>{
                'updateStore': _storeJson(crossNightHour: storeHour),
              },
            };
          case 'raw':
            final query = request.variables?['query'] as String;
            final pageTwo = query.contains('after: "MA=="');
            return <String, dynamic>{
              'data': <String, dynamic>{
                'merchantUserInfo': <String, dynamic>{
                  'totalCount': users.length,
                  'nodes': pageTwo ? users.sublist(5) : users.sublist(0, 5),
                  'pageInfo': <String, dynamic>{
                    'endCursor': pageTwo ? 'NQ==' : 'MA==',
                    'hasNextPage': !pageTwo,
                  },
                },
              },
            };
        }
        return <String, dynamic>{'data': <String, dynamic>{}};
      });

      final host = TkwfHost.init(
        storageKey: 'merchant_app_widget_test',
        contracts: tkwfContracts,
        options: TkwfOptions(
          storage: storage,
          useSecureLogin: false,
          transport: transport,
        ),
      );
      addTearDown(host.dispose);
      await host.bootstrap();

      await tester.pumpWidget(
        TkwfScope(host: host, child: MerchantApp(host: host)),
      );
      await tester.pumpAndSettle();

      // Guard: unauthenticated /users redirects to /login.
      expect(find.byKey(const Key('login-submit')), findsOneWidget);

      await tester.enterText(find.byKey(const Key('login-password')), 'pw');
      await tester.tap(find.byKey(const Key('login-submit')));
      await tester.pumpAndSettle();

      // Login emits authChanges -> TkwfAuthNotifier -> GoRouter -> /users.
      expect(find.byKey(const Key('users-summary')), findsOneWidget);
      expect(find.byKey(const ValueKey('user-u-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('user-u-5')), findsOneWidget);
      expect(find.byKey(const ValueKey('user-u-6')), findsNothing);
      final summary1 =
          tester.widget<Text>(find.byKey(const Key('users-summary'))).data!;
      expect(summary1, contains('6'));
      expect(summary1, contains('hasNextPage=true'));

      // Store mutation button reflects the loaded store and toggles via updateStore.
      final storeSummary = find.byKey(const Key('store-summary'));
      expect(tester.widget<Text>(storeSummary).data, contains('=10'));
      await tester.tap(find.byKey(const Key('store-toggle-hour')));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(storeSummary).data, contains('=11'));
      await tester.tap(find.byKey(const Key('store-toggle-hour')));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(storeSummary).data, contains('=10'));

      // nextPage uses the endCursor of page 1.
      await tester.tap(find.byKey(const Key('users-next')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('user-u-6')), findsOneWidget);
      expect(find.byKey(const ValueKey('user-u-1')), findsNothing);
      final summary2 =
          tester.widget<Text>(find.byKey(const Key('users-summary'))).data!;
      expect(summary2, contains('2'));
      expect(summary2, contains('hasNextPage=false'));

      // Logout clears session -> authChanges -> GoRouter -> /login.
      await tester.tap(find.byKey(const Key('users-logout')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('login-submit')), findsOneWidget);
      expect(host.isAuthenticated, isFalse);
    },
  );
}
