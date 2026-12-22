import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../../contract/tkwf_contract.g.dart';
import '../lab_harness.dart';
import '../lab_host.dart';
import '../lab_scenario.dart';

/// A service type that is intentionally absent from the generated registry.
class LabUnregisteredService extends TkwfService {
  LabUnregisteredService(super.context);
}

/// C4: generated QueryBuilder gaps (pageInfo cursor, fail-loud paging, cursor
/// invalidation, enum/Decimal literals, strict select decode, hidden registry).
List<LabScenarioCase> queryScenarios() {
  return <LabScenarioCase>[
    LabScenarioCase(
      id: 'C4-01',
      matrix: 'C4',
      title: 'page 1 requests pageInfo and nextPage uses the end cursor',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          final builder = bundle.host.user.query<PaymentLog>()..page(1, 5);
          final page1 = await builder.toPage();
          labExpectEquals(page1.items.length, 5, 'page 1 size');
          labExpectEquals(page1.pageInfo?.endCursor, 'MA==', 'page 1 cursor');
          labExpect(page1.pageInfo?.hasNextPage ?? false, 'has next page');
          labExpect(
            builder
                .compileGraphQL()
                .contains('pageInfo { endCursor hasNextPage }'),
            'document requests pageInfo',
          );
          builder.nextPage();
          final page2 = await builder.toPage();
          labExpectEquals(page2.items.length, 3, 'page 2 size');
          labExpectEquals(page2.items.first.id, 6, 'page 2 starts at id 6');
          labExpectEquals(page2.pageInfo?.hasNextPage, false, 'no next page');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C4-02',
      matrix: 'C4',
      title: 'page(n>1) without a prior cursor fails loud',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          bundle.backend.requests.clear();
          var code = '';
          try {
            final builder = bundle.host.user.query<PaymentLog>()..page(2, 5);
            await builder.toPage();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
            code,
            TkwfErrorCodes.invalidArgument,
            'page(2) without cursor',
          );
          labExpectEquals(bundle.backend.callCount, 0, 'no request issued');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C4-03',
      matrix: 'C4',
      title: 'filter changes invalidate the page cursor',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          final builder = bundle.host.user.query<PaymentLog>()..page(1, 5);
          await builder.toPage();
          builder.nextPage();
          await builder.toPage();
          builder.where((f) => f.remark.eq('lab-1'));
          var code = '';
          try {
            builder.nextPage();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
            code,
            TkwfErrorCodes.invalidArgument,
            'cursor invalidated after where()',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C4-04',
      matrix: 'C4',
      title: 'enum literals stay bare and invalid names fail loud',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          final builder = bundle.host.user.query<PaymentLog>()..page(1, 1);
          builder.where((f) => f.status.eq(PaymentLogStatus.paid));
          final document = builder.compileGraphQL();
          labExpect(
            document.contains('status: { eq: PAID }'),
            'enum stays a bare GraphQL name',
            actual: document,
          );
          labExpect(
            !document.contains('"PAID"'),
            'enum is not JSON-quoted',
            actual: document,
          );
          var code = '';
          try {
            TkwfGraphQLRawLiteral.enumValue('bad-name');
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
            code,
            TkwfErrorCodes.invalidArgument,
            'invalid enum name fails loud',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C4-05',
      matrix: 'C4',
      title: 'Decimal filters emit bare tokens and decode as strings',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          final builder = bundle.host.user.query<PaymentLog>()..page(1, 1);
          builder.where((f) => f.amount.gt('100.50'));
          final document = builder.compileGraphQL();
          labExpect(
            document.contains('amount: { gt: 100.50 }'),
            'Decimal stays a bare token',
            actual: document,
          );
          final page = await builder.toPage();
          labExpectEquals(
            page.items.first.amount.runtimeType.toString(),
            'String',
            'Decimal decodes to String',
          );
          var rejected = false;
          try {
            PaymentLog.fromJson(<String, dynamic>{
              'id': 1,
              'amount': 12.5,
              'paymentTime': '2026-01-01T00:00:00Z',
              'status': 'PAID',
            });
          } on FormatException {
            rejected = true;
          }
          labExpect(rejected, 'JSON number Decimal is rejected');
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C4-06',
      matrix: 'C4',
      title: 'select() with partial payload fails strict decode',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          bundle.backend.setScenario(LabScenario.partialSelect);
          var code = '';
          try {
            final builder = bundle.host.user.query<PaymentLog>()
              ..page(1, 1)
              ..select((s) => <SelectFieldToken>[s.id]);
            await builder.toPage();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
            code,
            TkwfErrorCodes.invalidArgument,
            'partial payload fails loud',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
    LabScenarioCase(
      id: 'C4-07',
      matrix: 'C4',
      title: 'unregistered service fails loud',
      run: () async {
        final bundle = LabHostFactory.mock(useSecureLogin: false);
        try {
          await bundle.host.bootstrap();
          await bundle.host.guest.loginByPassword('admin', 'pw');
          var code = '';
          try {
            bundle.host.user.use<LabUnregisteredService>();
          } on DomainClientError catch (error) {
            code = error.code;
          }
          labExpectEquals(
            code,
            TkwfErrorCodes.invalidArgument,
            'unregistered service',
          );
        } finally {
          await bundle.dispose();
        }
      },
    ),
  ];
}
