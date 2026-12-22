import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_storage.dart';

/// C7: storage failure/repair gaps (write failure must not fake a login;
/// corrupted payload must be cleared with a diagnostic).
List<LabScenarioCase> storageScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C7-01',
      matrix: 'C7',
      title:
          'login write failure never leaves an authenticated in-memory state',
      run: () async {
        final storage = LabRecordingStorage();
        final bundle = LabHostFactory.mock(
          useSecureLogin: false,
          storage: storage,
        );
        try {
          await bundle.host.bootstrap();
          storage.writeErrorOnce = StateError('disk full');
          var failed = false;
          try {
            await bundle.host.guest.loginByPassword('admin', 'pw');
          } on StateError {
            failed = true;
          }
          labExpect(failed, 'login surfaces the storage failure');
          labExpect(!bundle.host.isAuthenticated, 'host stays unauthenticated');
          labExpect(
              storage.peek('sdk_lab_mock') == null, 'no session persisted');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C7-02',
      matrix: 'C7',
      title: 'corrupted session is cleared and reported',
      run: () async {
        final storage = LabRecordingStorage(
          seed: <String, String>{'sdk_lab_mock': '{"sessionKey":'},
        );
        final bundle = LabHostFactory.mock(
          useSecureLogin: false,
          storage: storage,
        );
        try {
          await bundle.host.bootstrap();
          labExpect(!bundle.host.isAuthenticated, 'corrupted session dropped');
          labExpect(storage.peek('sdk_lab_mock') == null, 'storage cleared');
          labExpect(
            bundle.log.globalErrors.isNotEmpty,
            'diagnostic reported via onGlobalError',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
