import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../../contract/tkwf_contract.g.dart';
import '../lab_error_presenter.dart';
import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_scenario.dart';

/// C5: error presentation and 429 countdown inputs.
/// C6: RPC events through the real transport pipeline.
List<LabScenarioCase> errorEventScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C5-01',
      matrix: 'C5',
      title: 'ProblemDetails envelope maps to a complete LabErrorView',
      run: () async {
        final bundle = LabHostFactory.wire(scenario: LabScenario.badRequest400);
        try {
          await bundle.host.bootstrap();
          DomainClientError? error;
          try {
            await bundle.host.guest
                .use<PaymentLogQueryService>()
                .paymentLog(first: 1);
          } on DomainClientError catch (caught) {
            error = caught;
          }
          labExpect(error != null, '400 raised');
          final view = LabErrorView.fromError(error!);
          labExpectEquals(view.code, TkwfErrorCodes.invalidArgument, 'code');
          labExpectEquals(view.httpStatus, 400, 'httpStatus');
          labExpectEquals(view.traceId, 'lab-trace', 'traceId');
          labExpectEquals(
            view.translationKey,
            'Validation.Failed',
            'translationKey',
          );
          labExpectEquals(view.messageArgs?.join(','), 'name', 'messageArgs');
          labExpectEquals(view.action, LabErrorAction.formError, 'action');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C5-02',
      matrix: 'C5',
      title: '429 exposes retryAfterSeconds for a countdown',
      run: () async {
        final bundle =
            LabHostFactory.wire(scenario: LabScenario.rateLimited429);
        try {
          await bundle.host.bootstrap();
          DomainClientError? error;
          try {
            await bundle.host.guest
                .use<PaymentLogQueryService>()
                .paymentLog(first: 1);
          } on DomainClientError catch (caught) {
            error = caught;
          }
          labExpect(error != null, '429 raised');
          final view = LabErrorView.fromError(error!);
          labExpectEquals(view.code, TkwfErrorCodes.rateLimited, 'code');
          labExpectEquals(view.retryAfterSeconds, 2, 'retryAfterSeconds');
          labExpectEquals(
            view.action,
            LabErrorAction.retryWithCountdown,
            'action',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C5-03',
      matrix: 'C5',
      title: 'GraphQL AUTH_FAILED is not aliased to AUTH_EXPIRED',
      run: () async {
        final bundle =
            LabHostFactory.wire(scenario: LabScenario.authFailedGraphQL);
        try {
          await bundle.host.bootstrap();
          DomainClientError? error;
          try {
            await bundle.host.guest
                .use<PaymentLogQueryService>()
                .paymentLog(first: 1);
          } on DomainClientError catch (caught) {
            error = caught;
          }
          labExpect(error != null, 'GraphQL error raised');
          labExpectEquals(
              error!.code, TkwfErrorCodes.authFailed, 'AUTH_FAILED');
          labExpectEquals(
            LabErrorView.fromError(error).action,
            LabErrorAction.formError,
            'AUTH_FAILED action',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C6-01',
      matrix: 'C6',
      title: 'events flow through GraphQLTransport; missing data becomes {}',
      run: () async {
        final bundle = LabHostFactory.wire(scenario: LabScenario.eventEnvelope);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest
              .use<PaymentLogQueryService>()
              .paymentLog(first: 1);
          labExpectEquals(bundle.log.events.length, 2, 'two valid events');
          labExpectEquals(
            bundle.log.events.first.name,
            'payment.updated',
            'event name',
          );
          labExpectEquals(
            bundle.log.events[1].data,
            const <String, dynamic>{},
            'missing data normalised to {}',
          );
          labExpect(
            bundle.log.events.every((event) => event.name.isNotEmpty),
            'empty event names are not emitted',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C6-02',
      matrix: 'C6',
      title: 'unsubscribing stops event delivery',
      run: () async {
        final bundle = LabHostFactory.wire(scenario: LabScenario.eventEnvelope);
        try {
          await bundle.host.bootstrap();
          var received = 0;
          final unsubscribe = bundle.host
              .getEventBus()
              .on('payment.updated', (_) => received++);
          await bundle.host.guest
              .use<PaymentLogQueryService>()
              .paymentLog(first: 1);
          labExpectEquals(received, 2, 'subscribed twice');
          unsubscribe();
          await bundle.host.guest
              .use<PaymentLogQueryService>()
              .paymentLog(first: 1);
          labExpectEquals(received, 2, 'no delivery after unsubscribe');
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
