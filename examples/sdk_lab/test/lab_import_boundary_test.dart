import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/lab_paths.dart';

void main() {
  test('[boundary] lib/lab never imports Flutter or UI layers', () {
    final labDir = Directory('${labRoot().path}${Platform.pathSeparator}lib'
        '${Platform.pathSeparator}lab');
    final offenders = <String>[];
    final importPattern =
        RegExp(r'''^\s*import\s+['"]([^'"]+)['"]''', multiLine: true);

    for (final entity in labDir.listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final text = entity.readAsStringSync();
      for (final match in importPattern.allMatches(text)) {
        final target = match.group(1)!;
        final isFlutter = target == 'dart:ui' ||
            target.startsWith('package:flutter') ||
            target.startsWith('package:material_ui');
        final isUiLayer =
            target.contains('pages/') || target.contains('app.dart');
        if (isFlutter || isUiLayer) {
          offenders.add('${entity.path}: $target');
        }
      }
    }
    expect(offenders, isEmpty, reason: offenders.join('\n'));
  });
}
