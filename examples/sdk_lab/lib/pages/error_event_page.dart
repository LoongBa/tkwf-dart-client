import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../contract/tkwf_contract.g.dart';
import '../lab/lab_error_presenter.dart';
import '../lab/lab_host.dart';
import '../lab/lab_scenario.dart';
import 'page_scaffold.dart';

class ErrorEventPage extends StatefulWidget {
  const ErrorEventPage({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<ErrorEventPage> createState() => _ErrorEventPageState();
}

class _ErrorEventPageState extends State<ErrorEventPage> {
  LabErrorView? _view;
  Timer? _countdown;
  int _remaining = 0;
  final List<String> _events = <String>[];
  void Function()? _unsubscribe;

  @override
  void initState() {
    super.initState();
    _unsubscribe = widget.bundle.host.getEventBus().on(
      'payment.updated',
      (event) {
        if (!mounted) return;
        setState(() => _events.add('${event.name} ${event.data}'));
      },
    );
  }

  @override
  void dispose() {
    _countdown?.cancel();
    _unsubscribe?.call();
    super.dispose();
  }

  Future<void> _invoke(LabScenario scenario) async {
    widget.bundle.backend.setScenario(scenario);
    try {
      await widget.bundle.host.guest
          .use<PaymentLogQueryService>()
          .paymentLog(first: 1);
      if (mounted) setState(() => _view = null);
    } on DomainClientError catch (error) {
      if (!mounted) return;
      final view = LabErrorView.fromError(error);
      setState(() => _view = view);
      final seconds = view.retryAfterSeconds;
      if (seconds != null) {
        _startCountdown(seconds.round());
      }
    }
  }

  void _startCountdown(int seconds) {
    _countdown?.cancel();
    _remaining = seconds;
    _countdown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() => _remaining--);
      if (_remaining <= 0) timer.cancel();
    });
  }

  @override
  Widget build(BuildContext context) {
    final view = _view;
    return LabPageScaffold(
      title: 'Errors & events',
      children: <Widget>[
        Wrap(
          spacing: 8,
          children: <Widget>[
            _button('error-400', '400', LabScenario.badRequest400),
            _button('error-403', '403', LabScenario.forbidden403),
            _button('error-429', '429', LabScenario.rateLimited429),
            _button('error-401', '401', LabScenario.authExpired401),
            _button(
                'error-graphql', 'AUTH_FAILED', LabScenario.authFailedGraphQL),
            OutlinedButton(
              key: const Key('error-events'),
              onPressed: () async {
                widget.bundle.backend.setScenario(LabScenario.eventEnvelope);
                await widget.bundle.host.guest
                    .use<PaymentLogQueryService>()
                    .paymentLog(first: 1);
                widget.bundle.backend.setScenario(LabScenario.normal);
              },
              child: const Text('Emit events'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (view != null) ...<Widget>[
          Text('${view.code} (${view.httpStatus})',
              key: const Key('error-code')),
          Text(view.summary, key: const Key('error-summary')),
          Text('action: ${view.action.name}', key: const Key('error-action')),
          if (view.retryAfterSeconds != null)
            Text('retry in $_remaining s', key: const Key('error-countdown')),
        ],
        const Divider(height: 32),
        Text('Events', style: Theme.of(context).textTheme.titleMedium),
        for (final event in _events) Text(event, key: const Key('event-line')),
      ],
    );
  }

  Widget _button(String key, String label, LabScenario scenario) {
    return OutlinedButton(
      key: Key(key),
      onPressed: () => _invoke(scenario),
      child: Text(label),
    );
  }
}
