/// Assertions shared by the CLI runner and `flutter test`.
///
/// Scenarios throw [LabCheckFailure] on the first violated expectation; tests
/// then append UI-specific expectations of their own.
class LabCheckFailure implements Exception {
  LabCheckFailure(
    this.label, {
    this.expected,
    this.actual,
    this.context,
  });

  final String label;
  final Object? expected;
  final Object? actual;
  final String? context;

  @override
  String toString() {
    final buffer = StringBuffer('LabCheck failed: $label');
    if (expected != null) buffer.write(' | expected: $expected');
    if (actual != null) buffer.write(' | actual: $actual');
    if (context != null) buffer.write(' | context: $context');
    return buffer.toString();
  }
}

void labExpect(
  bool condition,
  String label, {
  Object? expected,
  Object? actual,
  String? context,
}) {
  if (condition) return;
  throw LabCheckFailure(label,
      expected: expected, actual: actual, context: context);
}

void labExpectEquals(Object? actual, Object? expected, String label) {
  if (actual == expected) return;
  throw LabCheckFailure(label, expected: expected, actual: actual);
}

/// A scenario: an id (`C1-01`), its matrix row (`C1`) and a body.
class LabScenarioCase {
  const LabScenarioCase({
    required this.id,
    required this.matrix,
    required this.title,
    required this.run,
  });

  final String id;
  final String matrix;
  final String title;
  final Future<void> Function() run;
}

/// Waits for pending microtasks/timers used by the lab (no wall-clock sleeps in
/// assertions; callers pass the exact latency they configured).
Future<void> labWait(Duration duration) => Future<void>.delayed(duration);
