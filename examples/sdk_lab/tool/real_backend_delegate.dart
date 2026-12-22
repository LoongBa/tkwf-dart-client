import 'dart:io';

/// Environment-gated delegate for the real-backend walkthrough.
///
/// The real DMP contract lives in `examples/merchant_app`; sdk_lab deliberately
/// does not duplicate it. This script prints the delegation instructions and,
/// when `TKWF_ENDPOINT` is set, runs the existing walkthrough.
Future<void> main() async {
  final endpoint = Platform.environment['TKWF_ENDPOINT'];
  stdout.writeln('Real-backend walkthrough lives in examples/merchant_app '
      '(DMP contract, not the sdk_lab contract).');
  stdout.writeln('  TKWF_ENDPOINT=${endpoint ?? '(not set)'}');
  if (endpoint == null || endpoint.isEmpty) {
    stdout.writeln(
        '\nSet TKWF_ENDPOINT and re-run to execute the walkthrough, e.g.:');
    stdout.writeln(r'  $env:TKWF_ENDPOINT="http://localhost:5156/graphql"');
    stdout.writeln('  dart run tool/real_backend_delegate.dart');
    return;
  }

  final result = await Process.run(
    Platform.resolvedExecutable,
    <String>['run', 'tool/real_backend_walkthrough.dart'],
    workingDirectory: '${Directory.current.path}'
        '${Platform.pathSeparator}..${Platform.pathSeparator}merchant_app',
    environment: <String, String>{
      ...Platform.environment,
      'TKWF_ENDPOINT': endpoint,
    },
  );
  stdout.write(result.stdout);
  stderr.write(result.stderr);
  if (result.exitCode != 0) exitCode = result.exitCode;
}
