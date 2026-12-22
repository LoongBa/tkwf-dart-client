import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../lab/lab_fixture_meta.dart';
import '../lab/lab_host.dart';
import '../lab/lab_scenario.dart';
import 'page_scaffold.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final bundle = widget.bundle;
    final host = bundle.host;
    return LabPageScaffold(
      title: 'SDK Lab',
      actions: <Widget>[
        TextButton(
          key: const Key('home-logout'),
          onPressed: () async {
            await host.guest.logout();
          },
          child: const Text('Logout'),
        ),
      ],
      children: <Widget>[
        Text(
          'Host: ${bundle.mode.name} | auth: ${host.authState.runtimeType}',
          key: const Key('home-auth-state'),
        ),
        Text('User: ${host.currentUser?.userName ?? '-'}'),
        const SizedBox(height: 12),
        Text('Scenario', style: Theme.of(context).textTheme.titleMedium),
        DropdownButton<LabScenario>(
          key: const Key('home-scenario'),
          value: bundle.backend.current,
          isExpanded: true,
          items: <DropdownMenuItem<LabScenario>>[
            for (final scenario in LabScenario.values)
              DropdownMenuItem<LabScenario>(
                value: scenario,
                child: Text('${scenario.label} — ${scenario.description}'),
              ),
          ],
          onChanged: (value) {
            if (value == null) return;
            bundle.backend.setScenario(value);
            setState(() {});
          },
        ),
        const Divider(height: 32),
        _nav(context, 'Request pipeline', '/request', 'nav-request'),
        _nav(context, 'QueryBuilder', '/query', 'nav-query'),
        _nav(context, 'Errors & events', '/errors', 'nav-errors'),
        _nav(context, 'Storage & restart', '/storage', 'nav-storage'),
        const SizedBox(height: 24),
        Text(
          'Fixture v$supportedFixtureVersion · '
          '${bundle.host.contracts.services.length} services',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _nav(BuildContext context, String label, String route, String key) {
    return ListTile(
      key: Key(key),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.go(route),
    );
  }
}
