import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../contract/tkwf_contract.g.dart';
import '../lab/lab_host.dart';
import '../lab/lab_scenario.dart';
import 'page_scaffold.dart';

class QueryPage extends StatefulWidget {
  const QueryPage({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<QueryPage> createState() => _QueryPageState();
}

class _QueryPageState extends State<QueryPage> {
  String _result = 'No query yet.';

  Future<void> _run(String label, Future<Object?> Function() action) async {
    setState(() => _result = '$label …');
    try {
      final value = await action();
      if (mounted) setState(() => _result = '$label OK: $value');
    } on DomainClientError catch (error) {
      if (mounted) setState(() => _result = '$label ${error.code}');
    } finally {
      widget.bundle.backend.setScenario(LabScenario.normal);
    }
  }

  QueryBuilderBase<PaymentLog> get _builder =>
      widget.bundle.host.user.query<PaymentLog>();

  @override
  Widget build(BuildContext context) {
    return LabPageScaffold(
      title: 'QueryBuilder',
      children: <Widget>[
        FilledButton(
          key: const Key('query-page1'),
          onPressed: () => _run('page 1', () async {
            final page = await (_builder..page(1, 5)).toPage();
            return 'items=${page.items.length} cursor=${page.pageInfo?.endCursor} '
                'hasNext=${page.pageInfo?.hasNextPage}';
          }),
          child: const Text('Load page 1'),
        ),
        OutlinedButton(
          key: const Key('query-next'),
          onPressed: () => _run('next page', () async {
            final builder = _builder..page(1, 5);
            await builder.toPage();
            builder.nextPage();
            final page = await builder.toPage();
            return 'items=${page.items.length} first=${page.items.first.id}';
          }),
          child: const Text('Load page 2 via nextPage()'),
        ),
        OutlinedButton(
          key: const Key('query-enum'),
          onPressed: () => _run('enum filter', () async {
            final builder = _builder
              ..page(1, 5)
              ..where((f) => f.status.eq(PaymentLogStatus.paid));
            final page = await builder.toPage();
            return 'status=${page.items.first.status.wireValue} '
                'where=${builder.buildWhereClause()}';
          }),
          child: const Text('Filter status = PAID (bare enum)'),
        ),
        OutlinedButton(
          key: const Key('query-decimal'),
          onPressed: () => _run('decimal filter', () async {
            final page = await (_builder
                  ..page(1, 5)
                  ..where((f) => f.amount.gt('10.00')))
                .toPage();
            return 'amount=${page.items.first.amount} '
                'type=${page.items.first.amount.runtimeType}';
          }),
          child: const Text('Filter amount > 10.00 (Decimal string)'),
        ),
        OutlinedButton(
          key: const Key('query-partial'),
          onPressed: () => _run('strict select', () async {
            widget.bundle.backend.setScenario(LabScenario.partialSelect);
            final page = await (_builder
                  ..page(1, 1)
                  ..select((s) => <SelectFieldToken>[s.id]))
                .toPage();
            return 'items=${page.items.length}';
          }),
          child: const Text('Select only id (strict decode must fail)'),
        ),
        OutlinedButton(
          key: const Key('query-unregistered'),
          onPressed: () => _run('unregistered service', () async {
            widget.bundle.host.user.use<UnregisteredLabService>();
            return 'unexpected success';
          }),
          child: const Text('Use an unregistered service'),
        ),
        const SizedBox(height: 16),
        Text(_result, key: const Key('query-result')),
      ],
    );
  }
}

class UnregisteredLabService extends TkwfService {
  UnregisteredLabService(super.context);
}
