import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shared page frame for the lab screens.
class LabPageScaffold extends StatelessWidget {
  const LabPageScaffold({
    super.key,
    required this.title,
    required this.children,
    this.actions,
  });

  final String title;
  final List<Widget> children;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          key: const Key('page-home'),
          icon: const Icon(Icons.home),
          onPressed: () => context.go('/'),
        ),
        actions: actions,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: children,
      ),
    );
  }
}
