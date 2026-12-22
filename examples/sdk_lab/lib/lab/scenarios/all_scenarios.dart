import '../lab_harness.dart';
import 'auth_scenarios.dart';
import 'error_event_scenarios.dart';
import 'host_scenarios.dart';
import 'pipeline_scenarios.dart';
import 'query_scenarios.dart';
import 'resource_scenarios.dart';
import 'storage_scenarios.dart';

/// All pure-Dart lab scenarios, executed by both `flutter test` (authoritative)
/// and `tool/scenario_runner.dart` (convenience smoke).
List<LabScenarioCase> allLabScenarios() {
  return <LabScenarioCase>[
    ...hostScenarios(),
    ...authScenarios(),
    ...pipelineScenarios(),
    ...queryScenarios(),
    ...errorEventScenarios(),
    ...storageScenarios(),
    ...resourceScenarios(),
  ];
}
