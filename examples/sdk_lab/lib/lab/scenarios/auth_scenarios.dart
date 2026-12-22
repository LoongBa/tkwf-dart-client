import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../../contract/tkwf_contract.g.dart';
import '../lab_external_transport.dart';
import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_scenario.dart';

/// C2: auth lifecycle gaps (concurrent expiry, wire 401 pipeline, secure login
/// progress, external JWT retention, non-expiry failures).
List<LabScenarioCase> authScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C2-01',
      matrix: 'C2',
      title: 'concurrent 401 clears session/storage exactly once',
      run: () async {
        final bundle = LabHostFactory.mock(
          useSecureLogin: false,
          latency: const Duration(milliseconds: 20),
        );
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          final deletedBefore = bundle.storage.deleteCount;
          final unauthBefore =
              bundle.log.authStates.whereType<TkwfAuthUnauthenticated>().length;
          bundle.backend.setScenario(LabScenario.authRequired401);
          final codes = <String>[];
          Future<void> call() async {
            try {
              await (bundle.host.user.query<PaymentLog>()..page(1, 1)).toPage();
            } on DomainClientError catch (error) {
              codes.add(error.code);
            }
          }

          await Future.wait(<Future<void>>[call(), call()]);
          labExpectEquals(codes.length, 2, 'both calls failed');
          labExpect(
            codes.every((code) => code == TkwfErrorCodes.authRequired),
            'both calls report AUTH_REQUIRED',
            actual: codes,
          );
          labExpectEquals(
            bundle.storage.deleteCount - deletedBefore,
            1,
            'storage deleted exactly once',
          );
          labExpectEquals(
            bundle.log.authStates.whereType<TkwfAuthUnauthenticated>().length -
                unauthBefore,
            1,
            'unauthenticated emitted once',
          );
          labExpectEquals(
            bundle.log.authRequiredCount,
            1,
            'onAuthRequired fired once',
          );
          labExpect(!bundle.host.isAuthenticated, 'host unauthenticated');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C2-02',
      matrix: 'C2',
      title: 'wire 401 body is normalised end to end',
      run: () async {
        final bundle = LabHostFactory.wire(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          labExpect(bundle.host.isAuthenticated, 'wire login authenticates');
          bundle.backend.setScenario(LabScenario.authRequired401);
          var code = '';
          try {
            await (bundle.host.user.query<PaymentLog>()..page(1, 1)).toPage();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(code, TkwfErrorCodes.authRequired, 'wire 401 code');
          labExpect(!bundle.host.isAuthenticated, 'wire 401 clears session');
          labExpect(
            bundle.storage.peek('sdk_lab_wire') == null,
            'wire 401 deletes storage',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C2-03',
      matrix: 'C2',
      title: 'secure login reports hashing/signing/submitting phases',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: true);
        try {
          await bundle.host.bootstrap();
          final phases = <String>[];
          final payload = await bundle.host.guest.loginAs(
            userName: 'admin',
            password: 'pw',
            iterations: 1000,
            onProgress: phases.add,
          );
          labExpectEquals(phases.join(','), 'hashing,signing,submitting',
              'secure phase order');
          labExpect(payload.success, 'secure login succeeds');
          labExpect(bundle.host.isAuthenticated, 'secure session established');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C2-04',
      matrix: 'C2',
      title: 'external JWT 401 keeps refreshToken and session',
      run: () async {
        final external = LabExternalTransport();
        final bundle = LabHostFactory.mock(externalLoginTransport: external);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest
              .loginByExternal('oauth', <String, String>{'code': 'lab'});
          labExpect(
            bundle.host.authState is TkwfExternalJwtAuth,
            'external session active',
          );
          final deletedBefore = bundle.storage.deleteCount;
          bundle.backend.setScenario(LabScenario.authRequired401);
          var code = '';
          try {
            await (bundle.host.user.query<PaymentLog>()..page(1, 1)).toPage();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
              code, TkwfErrorCodes.authRequired, 'external 401 code');
          labExpect(
            bundle.host.authState is TkwfExternalJwtAuth,
            'external session retained after 401',
          );
          labExpectEquals(
            bundle.storage.deleteCount,
            deletedBefore,
            'external session storage retained',
          );
          labExpect(
            bundle.storage.peek('sdk_lab_mock')!.contains('refreshToken'),
            'refreshToken still persisted',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C2-05',
      matrix: 'C2',
      title: 'invalid credentials do not clear an existing session',
      run: () async {
        final bundle = LabHostFactory.wire(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          bundle.backend.setScenario(LabScenario.invalidCredentials401);
          var code = '';
          try {
            await bundle.host.user.use<SystemService>().ping();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
            code,
            TkwfErrorCodes.invalidCredentials,
            'invalid credentials code',
          );
          labExpect(
            bundle.host.isAuthenticated,
            'session retained for INVALID_CREDENTIALS',
          );
          labExpectEquals(
            bundle.log.authFailedCount,
            1,
            'onAuthFailed fired once',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C2-06',
      matrix: 'C2',
      title: 'logout clears session and subsequent calls need auth',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginAs(userName: 'admin', password: 'pw');
          await bundle.host.guest.logout();
          labExpect(!bundle.host.isAuthenticated, 'logout clears session');
          labExpect(
            bundle.storage.peek('sdk_lab_mock') == null,
            'logout deletes storage',
          );
          var code = '';
          try {
            await (bundle.host.user.query<PaymentLog>()..page(1, 1)).toPage();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
              code, TkwfErrorCodes.authRequired, 'post-logout code');
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
