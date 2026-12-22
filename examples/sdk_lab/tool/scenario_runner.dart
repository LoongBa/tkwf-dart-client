import 'dart:io';

import 'package:sdk_lab/lab/scenarios/all_scenarios.dart';

/// Convenience smoke runner (pure Dart, no Flutter).
///
/// The authoritative automated entry point is `flutter test`
/// (`--reporter json` for machine-readable output). This runner executes the
/// same scenario functions and prints a compact PASS/FAIL list so the SDK can
/// be exercised without the test harness.
Future<void> main(List<String> args) async {
  final filter = _option(args, '--filter');
  var passed = 0;
  var failed = 0;
  for (final scenario in allLabScenarios()) {
    final label = '${scenario.id} ${scenario.title}';
    if (filter != null &&
        !scenario.id.contains(filter) &&
        !scenario.matrix.contains(filter)) {
      continue;
    }
    final started = DateTime.now();
    try {
      await scenario.run();
      passed++;
      stdout.writeln('PASS  $label (${_ms(started)} ms)');
    } catch (error) {
      failed++;
      stdout.writeln('FAIL  $label');
      stdout.writeln('      $error');
    }
  }
  stdout.writeln('\nsummary: $passed passed, $failed failed');
  if (failed > 0) exitCode = 1;
}

int _ms(DateTime started) => DateTime.now().difference(started).inMilliseconds;

String? _option(List<String> args, String name) {
  final index = args.indexOf(name);
  if (index < 0 || index + 1 >= args.length) return null;
  return args[index + 1];
}
