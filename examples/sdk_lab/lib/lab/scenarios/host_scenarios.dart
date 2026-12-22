import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../../contract/tkwf_contract.g.dart';
import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_storage.dart';
import '../lab_transport.dart';

/// C1: host/session gaps (restart with generated types, dispose, pre-bootstrap).
List<LabScenarioCase> hostScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C1-01',
      matrix: 'C1',
      title: 'restart restores session and keeps generated query working',
      run: () async {
        final storage = LabRecordingStorage();
        var bundle = LabHostFactory.mock(
          storageKey: 'lab_c1_restart',
          storage: storage,
        );
        await bundle.host.bootstrap();
        await bundle.host.guest.loginByPassword('admin', 'pw');
        labExpect(bundle.host.isAuthenticated, 'login authenticates');
        labExpect(storage.peek('lab_c1_restart') != null, 'session persisted');
        final page1 =
            await (bundle.host.user.query<PaymentLog>()..page(1, 2)).toPage();
        labExpectEquals(page1.items.length, 2, 'query works before restart');
        await bundle.dispose();

        bundle = LabHostFactory.mock(
          storageKey: 'lab_c1_restart',
          storage: storage,
        );
        try {
          await bundle.host.bootstrap();
          labExpect(bundle.host.isAuthenticated, 'restored after restart');
          labExpectEquals(
            bundle.host.currentUser?.userName,
            'admin',
            'restored user name',
          );
          final page2 =
              await (bundle.host.user.query<PaymentLog>()..page(1, 2)).toPage();
          labExpectEquals(page2.items.length, 2, 'query works after restart');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C1-02',
      matrix: 'C1',
      title: 'dispose is idempotent and closes the transport once',
      run: () async {
        final backend = LabBackend();
        final transport = LabCountingTransport(backend.handleMock);
        final bundle = LabHostFactory.mock(transport: transport);
        await bundle.host.bootstrap();
        var closed = false;
        bundle.host.authChanges.listen((_) {}, onDone: () => closed = true);
        await bundle.dispose();
        await bundle.dispose();
        labExpectEquals(transport.closeCount, 1, 'transport closed once');
        labExpect(closed, 'authChanges closed after dispose');
        labExpect(
          bundle.host.isAuthenticated == false,
          'disposed host stays unauthenticated',
        );
      },
    ),
    LabScenarioCase(
      id: 'C1-03',
      matrix: 'C1',
      title: 'user access before bootstrap / without session fails loud',
      run: () async {
        final bundle = LabHostFactory.mock();
        try {
          var stateError = false;
          try {
            bundle.host.user;
          } on StateError {
            stateError = true;
          }
          labExpect(stateError, 'user before bootstrap throws StateError');
          await bundle.host.bootstrap();
          var authRequired = false;
          try {
            bundle.host.user;
          } on DomainClientError catch (error) {
            authRequired = error.code == TkwfErrorCodes.authRequired;
          }
          labExpect(authRequired, 'user without session throws AUTH_REQUIRED');
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
