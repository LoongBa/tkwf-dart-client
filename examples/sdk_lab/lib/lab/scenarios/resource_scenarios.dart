import '../../contract/tkwf_contract.g.dart';
import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_scenario.dart';

/// C12: resource-lifecycle assertions (structural, no wall-clock benchmarks).
List<LabScenarioCase> resourceScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C12-01',
      matrix: 'C12',
      title: 'event burst is isolated and clear() stops delivery',
      run: () async {
        final bundle = LabHostFactory.wire(scenario: LabScenario.eventEnvelope);
        try {
          await bundle.host.bootstrap();
          bundle.backend.burstCount = 1000;
          var received = 0;
          var throwing = 0;
          final unsubscribe = bundle.host.getEventBus().on('lab.burst', (_) {
            received++;
            if (received == 1) {
              throwing++;
              throw StateError('handler failure must be isolated');
            }
          });
          try {
            await bundle.host.guest
                .use<PaymentLogQueryService>()
                .paymentLog(first: 1);
          } finally {
            unsubscribe();
          }
          labExpectEquals(received, 1000, 'all burst events delivered');
          labExpectEquals(throwing, 1, 'handler exception isolated');
          final loggedBefore = bundle.log.events.length;
          bundle.host.getEventBus().clear();
          bundle.backend.burstCount = 0;
          await bundle.host.guest
              .use<PaymentLogQueryService>()
              .paymentLog(first: 1);
          labExpectEquals(
            bundle.log.events.length,
            loggedBefore,
            'clear() removed previously registered handlers',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
