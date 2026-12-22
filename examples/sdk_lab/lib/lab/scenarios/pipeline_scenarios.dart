import 'dart:async';

import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../../contract/tkwf_contract.g.dart';
import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_scenario.dart';

/// C3: request pipeline composition through host + generated services + wire
/// transport (retry/timeout/cancel/tenant/idempotency).
List<LabScenarioCase> pipelineScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C3-01',
      matrix: 'C3',
      title: 'tenant precedence call > zone > static (headers)',
      run: () async {
        final bundle = LabHostFactory.wire(tenantId: 'static');
        try {
          await bundle.host.bootstrap();
          final service = bundle.host.guest.use<PaymentLogQueryService>();
          await service.paymentLog(first: 1);
          await TkwfTenantScope.runWithTenantValue(
            const TenantSpecific('zone'),
            () => service.paymentLog(first: 1),
          );
          await TkwfTenantScope.runWithTenantValue(
            const TenantSpecific('zone'),
            () => service.paymentLog(
              first: 1,
              options: const TkwfCallOptions(
                tenantId: TenantSpecific('call'),
              ),
            ),
          );
          await service.paymentLog(
            first: 1,
            options: const TkwfCallOptions(tenantId: TenantSuppress()),
          );
          final headers = bundle.backend.requests
              .map((record) => record.header('x-tenant-id'))
              .toList();
          labExpectEquals(headers[0], 'static', 'static tenant header');
          labExpectEquals(headers[1], 'zone', 'zone overrides static');
          labExpectEquals(headers[2], 'call', 'call overrides zone');
          labExpectEquals(headers[3], null, 'call suppress omits header');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C3-02',
      matrix: 'C3',
      title: 'pre-cancel and cancel-during-wait stop the pipeline',
      run: () async {
        final bundle =
            LabHostFactory.wire(latency: const Duration(milliseconds: 80));
        try {
          await bundle.host.bootstrap();
          final service = bundle.host.guest.use<PaymentLogQueryService>();
          final preCancelled = TkwfCancelToken()..cancel();
          var preCode = '';
          try {
            await service.paymentLog(
              first: 1,
              options: TkwfCallOptions(cancelToken: preCancelled),
            );
          } on DomainClientError catch (error) {
            preCode = error.code;
          }
          labExpectEquals(preCode, TkwfErrorCodes.cancelled, 'pre-cancel code');
          labExpectEquals(
              bundle.backend.callCount, 0, 'pre-cancel sends nothing');

          final token = TkwfCancelToken();
          final pending = service.paymentLog(
            first: 1,
            options: TkwfCallOptions(cancelToken: token),
          );
          await labWait(const Duration(milliseconds: 10));
          token.cancel();
          var code = '';
          try {
            await pending;
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(code, TkwfErrorCodes.cancelled, 'cancel code');
          labExpectEquals(bundle.backend.callCount, 1, 'cancel stops retries');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C3-03',
      matrix: 'C3',
      title: 'timeout is first-wins against a later caller cancel',
      run: () async {
        final bundle =
            LabHostFactory.wire(latency: const Duration(milliseconds: 120));
        Timer? pendingCancel;
        try {
          await bundle.host.bootstrap();
          final service = bundle.host.guest.use<PaymentLogQueryService>();
          final later = TkwfCancelToken();
          final pending = service.paymentLog(
            first: 1,
            options: TkwfCallOptions(cancelToken: later, timeoutMs: 20),
          );
          pendingCancel = Timer(const Duration(milliseconds: 60), later.cancel);
          var code = '';
          try {
            await pending;
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(code, TkwfErrorCodes.timeout, 'timeout wins');
          labExpectEquals(
              bundle.backend.callCount, 1, 'timeout does not retry');
        } finally {
          pendingCancel?.cancel();
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C3-04',
      matrix: 'C3',
      title: 'retry: query retries, mutation and 429 do not',
      run: () async {
        final queryBundle = LabHostFactory.wire();
        try {
          await queryBundle.host.bootstrap();
          queryBundle.backend.failuresBeforeSuccess = 2;
          await queryBundle.host.guest
              .use<PaymentLogQueryService>()
              .paymentLog(first: 1);
          labExpectEquals(
              queryBundle.backend.callCount, 3, 'query retried twice');
        } finally {
          await queryBundle.dispose();
        }

        final mutationBundle = LabHostFactory.wire();
        try {
          await mutationBundle.host.bootstrap();
          mutationBundle.backend.failuresBeforeSuccess = 2;
          var code = '';
          try {
            await mutationBundle.host.guest
                .use<PaymentLogManageService>()
                .updatePaymentRemark(id: 1, remark: 'x');
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(code, TkwfErrorCodes.serverError, 'mutation fails');
          labExpectEquals(
            mutationBundle.backend.callCount,
            1,
            'mutation is not retried',
          );
        } finally {
          await mutationBundle.dispose();
        }

        final rateBundle = LabHostFactory.wire(
          scenario: LabScenario.rateLimited429,
          retry: const TkwfRetryConfig(
            maxAttempts: 3,
            baseDelaySeconds: 0.01,
            maxDelaySeconds: 0.02,
            jitter: false,
            retryOn: <String>['RATE_LIMITED'],
          ),
        );
        try {
          await rateBundle.host.bootstrap();
          var code = '';
          num? retryAfter;
          try {
            await rateBundle.host.guest
                .use<PaymentLogQueryService>()
                .paymentLog(first: 1);
          } on DomainClientError catch (error) {
            code = error.code;
            retryAfter = error.retryAfterSeconds;
          }
          labExpectEquals(code, TkwfErrorCodes.rateLimited, '429 code');
          labExpectEquals(retryAfter, 2, '429 retryAfterSeconds');
          labExpectEquals(rateBundle.backend.callCount, 1, '429 never retried');
        } finally {
          await rateBundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C3-05',
      matrix: 'C3',
      title: 'idempotencyKey enables mutation retry without going on the wire',
      run: () async {
        final bundle = LabHostFactory.wire(
          retry: const TkwfRetryConfig(
            maxAttempts: 3,
            baseDelaySeconds: 0.01,
            maxDelaySeconds: 0.02,
            jitter: false,
            retryMutations: true,
          ),
        );
        try {
          await bundle.host.bootstrap();
          bundle.backend.failuresBeforeSuccess = 2;
          final updated = await bundle.host.guest
              .use<PaymentLogManageService>()
              .updatePaymentRemark(
                id: 1,
                remark: 'lab',
                options: const TkwfCallOptions(idempotencyKey: 'lab-key'),
              );
          labExpectEquals(updated.id, 1, 'mutation eventually succeeds');
          labExpectEquals(
              bundle.backend.callCount, 3, 'keyed mutation retried');
          for (final record in bundle.backend.requests) {
            labExpect(
              !(record.body ?? '').contains('idempotencyKey'),
              'idempotencyKey stays off the wire',
              actual: record.body,
            );
          }
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
