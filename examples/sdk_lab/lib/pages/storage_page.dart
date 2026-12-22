import 'package:material_ui/material_ui.dart';

import '../lab/lab_host.dart';
import 'page_scaffold.dart';

class StoragePage extends StatefulWidget {
  const StoragePage({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<StoragePage> createState() => _StoragePageState();
}

class _StoragePageState extends State<StoragePage> {
  @override
  Widget build(BuildContext context) {
    final snapshot = widget.bundle.storage.snapshot();
    return LabPageScaffold(
      title: 'Storage & restart',
      children: <Widget>[
        Text(
            'read=${widget.bundle.storage.readCount} '
            'write=${widget.bundle.storage.writeCount} '
            'delete=${widget.bundle.storage.deleteCount}',
            key: const Key('storage-counters')),
        const SizedBox(height: 8),
        Text(
          snapshot.isEmpty ? 'storage empty' : snapshot.toString(),
          key: const Key('storage-snapshot'),
        ),
        const SizedBox(height: 16),
        OutlinedButton(
          key: const Key('storage-logout'),
          onPressed: () async {
            await widget.bundle.host.guest.logout();
            if (mounted) setState(() {});
          },
          child: const Text('Logout (clear session)'),
        ),
        OutlinedButton(
          key: const Key('storage-clear'),
          onPressed: () async {
            await widget.bundle.storage.delete('sdk_lab_wire');
            await widget.bundle.storage.delete('sdk_lab_mock');
            if (mounted) setState(() {});
          },
          child: const Text('Delete storage keys'),
        ),
        const SizedBox(height: 16),
        const Text(
          'Simulated restart: dispose the host, build a new one with the same '
          'LabRecordingStorage and call bootstrap() again (covered by C1/C7).',
        ),
      ],
    );
  }
}
