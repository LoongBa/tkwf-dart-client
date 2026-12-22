import 'package:flutter_test/flutter_test.dart';
import 'package:sdk_lab/lab/scenarios/all_scenarios.dart';

void main() {
  for (final scenario in allLabScenarios()) {
    test('[${scenario.matrix}] ${scenario.id} ${scenario.title}', () async {
      await scenario.run();
    });
  }
}
