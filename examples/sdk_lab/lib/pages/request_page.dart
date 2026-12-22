import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../contract/tkwf_contract.g.dart';
import '../lab/lab_host.dart';
import '../lab/lab_scenario.dart';
import 'page_scaffold.dart';

class RequestPage extends StatefulWidget {
  const RequestPage({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  String _result = 'No call yet.';

  Future<void> _run(String label, Future<Object?> Function() action) async {
    setState(() => _result = '$label …');
    try {
      final value = await action();
      if (mounted) setState(() => _result = '$label OK: $value');
    } on DomainClientError catch (error) {
      if (mounted) {
        setState(() => _result = '$label ${error.code} (${error.httpStatus})');
      }
    } finally {
      widget.bundle.backend.latency = Duration.zero;
      widget.bundle.backend.setScenario(LabScenario.normal);
    }
  }

  PaymentLogQueryService get _service =>
      widget.bundle.host.guest.use<PaymentLogQueryService>();

  @override
  Widget build(BuildContext context) {
    return LabPageScaffold(
      title: 'Request pipeline',
      children: <Widget>[
        FilledButton(
          key: const Key('request-tenant'),
          onPressed: () => _run('tenant call', () async {
            final page = await _service.paymentLog(
              first: 1,
              options: const TkwfCallOptions(tenantId: TenantSpecific('call')),
            );
            final header =
                widget.bundle.backend.requests.last.header('x-tenant-id');
            return 'items=${page?.nodes.length} tenant=$header';
          }),
          child: const Text('Call with call-level tenant'),
        ),
        OutlinedButton(
          key: const Key('request-cancel'),
          onPressed: () => _run('cancel', () async {
            widget.bundle.backend.latency = const Duration(milliseconds: 120);
            final token = TkwfCancelToken();
            final pending = _service.paymentLog(
              first: 1,
              options: TkwfCallOptions(cancelToken: token),
            );
            Timer(const Duration(milliseconds: 10), token.cancel);
            await pending;
            return 'unexpected success';
          }),
          child: const Text('Cancel after 10 ms'),
        ),
        OutlinedButton(
          key: const Key('request-timeout'),
          onPressed: () => _run('timeout', () async {
            widget.bundle.backend.latency = const Duration(milliseconds: 120);
            await _service.paymentLog(
              first: 1,
              options: const TkwfCallOptions(timeoutMs: 20),
            );
            return 'unexpected success';
          }),
          child: const Text('Timeout after 20 ms'),
        ),
        OutlinedButton(
          key: const Key('request-retry'),
          onPressed: () => _run('retry', () async {
            widget.bundle.backend.failuresBeforeSuccess = 2;
            await _service.paymentLog(first: 1);
            return 'attempts=${widget.bundle.backend.callCount}';
          }),
          child: const Text('Retry twice on HTTP 500'),
        ),
        const SizedBox(height: 16),
        Text(_result, key: const Key('request-result')),
      ],
    );
  }
}
