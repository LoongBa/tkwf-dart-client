import 'dart:io';

import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'package:merchant_app/contract/tkwf_contract.g.dart';

/// Automated real-backend walkthrough for the D07D §10.1/§10.3 minimal slice.
///
/// Run with the DMP-Lite merchant WebApi listening on localhost:5156:
///   dart run tool/real_backend_walkthrough.dart
///
/// Exercises bootstrap -> password login -> QueryBuilder page 1 -> nextPage
/// -> Service mutation (`StoreInfoService.listStores` + `updateStore` with
/// state restore) -> error paths (bad credentials, invalid session expiry,
/// anonymous mutation) -> logout -> cold-start restore (new host + same
/// storage).
///
/// The mutation uses `StoreInfoService` instead of `MerchantUserService`
/// lock/unlock because DMP-Lite does not register the History/Idempotent
/// extension stores required by the MerchantUser filters
/// (`SERVICE_NOT_CONFIGURED: History:IEntityHistoryStore`). See
/// `examples/merchant_app/README.md`.
const String _endpoint = String.fromEnvironment(
  'TKWF_ENDPOINT',
  defaultValue: 'http://localhost:5156/graphql',
);

int _failures = 0;

void _check(bool condition, String label) {
  if (condition) {
    stdout.writeln('PASS  $label');
  } else {
    _failures++;
    stdout.writeln('FAIL  $label');
  }
}

void _step(String message) => stdout.writeln('\n== $message');

String _describe(Object error) {
  if (error is DomainClientError) {
    return 'DomainClientError(code=${error.code}, httpStatus=${error.httpStatus}, '
        'traceId=${error.traceId}, message=${error.message})';
  }
  return '${error.runtimeType}: $error';
}

Future<void> main() async {
  stdout.writeln('endpoint: $_endpoint');
  final storage = InMemoryStorage();
  final globalErrors = <DomainClientError>[];
  final authEvents = <String>[];
  final host = TkwfHost.init(
    storageKey: 'dmp_merchant_walkthrough',
    contracts: tkwfContracts,
    options: TkwfOptions(
      endpoint: _endpoint,
      // DMP-Lite Merchant uses password login over SSL (loginByPassword);
      // the challenge-response secure path is covered by SDK tests.
      useSecureLogin: false,
      storage: storage,
      onGlobalError: globalErrors.add,
    ),
  );
  host.authChanges
      .listen((state) => authEvents.add(state.runtimeType.toString()));

  try {
    _step('0. bootstrap (empty storage)');
    await host.bootstrap();
    _check(!host.isAuthenticated, 'unauthenticated after bootstrap');
    _check(
        host.authState is TkwfAuthUnauthenticated, 'authState Unauthenticated');

    _step(
        '1. loginAs -> loginByPassword (useSecureLogin=false, DMP Merchant path)');
    final login = await host.guest.loginAs(
      userName: 'admin',
      password: '123456',
    );
    _check(login.success, 'login payload success=true');
    _check(host.isAuthenticated, 'host.isAuthenticated');
    _check(host.user.sessionKey != null,
        'host.user facade readable (sync, zero IO)');
    stdout.writeln(
      '      userName=${login.userName} '
      'sessionKeyLength=${host.user.sessionKey!.length}',
    );

    _step(
        '2. QueryBuilder page 1 (MerchantUserInfo, orderBy uId asc, pageSize=1)');
    final builder = host.user.query<MerchantUserInfo>()
      ..orderBy((f) => f.uId.asc())
      ..page(1, 1);
    final page1 = await builder.toPage();
    final first = page1.items.isEmpty ? null : page1.items.first;
    _check(first != null, 'page 1 has a node');
    _check(page1.totalCount >= 1, 'totalCount=${page1.totalCount}');
    stdout.writeln(
      '      page=${page1.pageNumber} totalCount=${page1.totalCount} '
      'node.userName=${first?.userName} isLocked=${first?.isLocked} '
      'endCursor=${page1.pageInfo?.endCursor} hasNextPage=${page1.pageInfo?.hasNextPage}',
    );

    _step('3. nextPage() -> page 2 (cursor-based pagination)');
    if ((page1.pageInfo?.hasNextPage ?? false) && page1.items.isNotEmpty) {
      builder.nextPage();
      final page2 = await builder.toPage();
      final second = page2.items.isEmpty ? null : page2.items.first;
      _check(page2.pageNumber == 2, 'page 2 pageNumber=2');
      _check(second != null, 'page 2 has a node');
      _check(second?.uId != first?.uId,
          'page 2 node differs from page 1 (uId order)');
      stdout.writeln(
        '      page=${page2.pageNumber} node.userName=${second?.userName} '
        'uId=${second?.uId} hasNextPage=${page2.pageInfo?.hasNextPage}',
      );
    } else {
      stdout.writeln('      (only one page available; nextPage skipped)');
    }

    _step('4. Service mutation: updateStore via use<StoreInfoService>()');
    final storeService = host.user.use<StoreInfoService>();
    final stores = await storeService.listStores(page: 1, pageSize: 1);
    _check(stores.items.isNotEmpty, 'loaded store for mutation');
    final store = stores.items.first;
    final originalHour = store.crossNightHour;
    stdout.writeln(
      '      target storeId=${store.id} name=${store.name} '
      'originalCrossNightHour=$originalHour',
    );
    final updated = await storeService.updateStore(
      storeId: store.id,
      crossNightHour: originalHour + 1,
    );
    _check(
      updated.crossNightHour == originalHour + 1,
      'mutation updated crossNightHour',
    );
    final restored = await storeService.updateStore(
      storeId: store.id,
      crossNightHour: originalHour,
    );
    _check(
      restored.crossNightHour == originalHour,
      'mutation restored original state',
    );

    _step('5a. error path: bad credentials (loginByPassword)');
    final badGuest = TkwfHost.init(
      storageKey: 'dmp_merchant_walkthrough_bad_login',
      contracts: tkwfContracts,
      options: TkwfOptions(endpoint: _endpoint, useSecureLogin: false),
    );
    await badGuest.bootstrap();
    try {
      final result = await badGuest.guest.loginByPassword(
        'no_such_user_walkthrough',
        'wrong-password',
      );
      stdout.writeln(
        '      loginByPassword returned payload success=${result.success} '
        '(no exception)',
      );
      _check(!result.success && !badGuest.isAuthenticated,
          'bad credentials rejected');
    } on DomainClientError catch (err) {
      stdout.writeln('      rejected: ${_describe(err)}');
      _check(!badGuest.isAuthenticated, 'bad credentials rejected');
    }
    await badGuest.dispose();

    _step('5b. error path: invalid session key -> 401 expiry handled by host');
    final expiredStorage = InMemoryStorage(seed: <String, String>{
      'dmp_merchant_walkthrough_expired':
          '{"sessionKey":"stale-invalid-session-key"}',
    });
    final expiredEvents = <String>[];
    final expiredErrors = <DomainClientError>[];
    final expiredHost = TkwfHost.init(
      storageKey: 'dmp_merchant_walkthrough_expired',
      contracts: tkwfContracts,
      options: TkwfOptions(
        endpoint: _endpoint,
        storage: expiredStorage,
        onGlobalError: expiredErrors.add,
      ),
    );
    expiredHost.authChanges
        .listen((s) => expiredEvents.add(s.runtimeType.toString()));
    await expiredHost.bootstrap();
    _check(expiredHost.isAuthenticated, 'stale session restored before call');
    DomainClientError? expiryError;
    try {
      await (expiredHost.user.query<MerchantUserInfo>()..page(1, 1)).toPage();
    } on DomainClientError catch (err) {
      expiryError = err;
    }
    _check(expiryError != null, 'stale session query rejected');
    if (expiryError != null) {
      stdout.writeln('      rejected: ${_describe(expiryError)}');
    }
    _check(!expiredHost.isAuthenticated, 'session cleared after 401');
    _check(
      expiredStorage.peek('dmp_merchant_walkthrough_expired') == null,
      'storage key deleted after 401',
    );
    _check(
      expiredEvents.contains('TkwfAuthUnauthenticated'),
      'authChanges emitted Unauthenticated',
    );
    stdout.writeln('      authChanges: ${expiredEvents.join(' -> ')}');
    await expiredHost.dispose();

    _step('5c. error path: anonymous mutation (permission boundary)');
    final anonHost = TkwfHost.init(
      storageKey: 'dmp_merchant_walkthrough_anon',
      contracts: tkwfContracts,
      options: TkwfOptions(endpoint: _endpoint),
    );
    await anonHost.bootstrap();
    DomainClientError? anonError;
    try {
      await anonHost.guest
          .use<StoreInfoService>()
          .updateStore(storeId: store.id, crossNightHour: originalHour + 1);
    } on DomainClientError catch (err) {
      anonError = err;
    }
    _check(anonError != null, 'anonymous mutation rejected');
    if (anonError != null) {
      stdout.writeln('      rejected: ${_describe(anonError)}');
    }
    await anonHost.dispose();

    _step('6. logout (session cleared + storage deleted + authChanges)');
    await host.guest.logout();
    _check(!host.isAuthenticated, 'unauthenticated after logout');
    _check(
      storage.peek('dmp_merchant_walkthrough') == null,
      'storage key deleted on logout',
    );
    _check(
      authEvents.contains('TkwfSessionKeyAuth') &&
          authEvents.last == 'TkwfAuthUnauthenticated',
      'authChanges sequence login -> logout',
    );
    stdout.writeln('      authChanges: ${authEvents.join(' -> ')}');
    var requiredError = false;
    try {
      await (host.user.query<MerchantUserInfo>()..page(1, 1)).toPage();
    } on DomainClientError catch (err) {
      requiredError = err.code == TkwfErrorCodes.authRequired;
      stdout.writeln('      after logout: ${_describe(err)}');
    } on StateError catch (err) {
      stdout.writeln('      after logout (host.user): ${err.message}');
    }
    _check(requiredError, 'host.user throws AUTH_REQUIRED after logout');

    _step('7. cold-start restore (new host instance + same storage)');
    final restoreStorage = InMemoryStorage();
    final hostA = TkwfHost.init(
      storageKey: 'dmp_merchant_walkthrough_restore',
      contracts: tkwfContracts,
      options: TkwfOptions(
        endpoint: _endpoint,
        useSecureLogin: false,
        storage: restoreStorage,
      ),
    );
    await hostA.bootstrap();
    final relogin = await hostA.guest.loginAs(
      userName: 'admin',
      password: '123456',
    );
    _check(relogin.success && hostA.isAuthenticated, 'host A logged in');
    await hostA.dispose();

    final hostB = TkwfHost.init(
      storageKey: 'dmp_merchant_walkthrough_restore',
      contracts: tkwfContracts,
      options: TkwfOptions(endpoint: _endpoint, storage: restoreStorage),
    );
    await hostB.bootstrap();
    _check(hostB.isAuthenticated, 'host B restored session from storage');
    _check(hostB.user.userName == 'admin',
        'restored userName=admin (no login call)');
    final restoredPage =
        await (hostB.user.query<MerchantUserInfo>()..page(1, 1)).toPage();
    _check(restoredPage.totalCount >= 1, 'query works with restored session');
    await hostB.guest.logout();
    _check(!hostB.isAuthenticated, 'host B logout cleared restored session');
    await hostB.dispose();

    stdout.writeln('\nglobalErrors observed: ${globalErrors.length}');
    _step('summary');
    if (_failures == 0) {
      stdout.writeln('WALKTHROUGH PASS');
    } else {
      stdout.writeln('WALKTHROUGH FAIL ($_failures failures)');
      exitCode = 1;
    }
  } finally {
    await host.dispose();
  }
}
