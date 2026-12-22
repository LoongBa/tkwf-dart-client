import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sdk_lab/lab/lab_fixture_meta.dart';

import 'support/lab_paths.dart';

void main() {
  group('[C9] generated contract and two-stage gate', () {
    test('[C9] manifest exposes authoritative REST metadata', () {
      final manifest =
          readJson(generatedContractFile('contract-manifest.json'));
      labExpectManifest(manifest);
    });

    test('[C9] generated headers pin schema/contract hashes', () {
      final registry =
          generatedContractFile('registry.g.dart').readAsStringSync();
      expect(registry, contains(contractSchemaHash));
      expect(registry, contains(contractHash));
      expect(registry, contains(contractGenerator));
    });

    test('[C9] operation set matches the authored contract', () {
      final manifest =
          readJson(generatedContractFile('contract-manifest.json'));
      final fields = (manifest['operations'] as List<dynamic>)
          .map((raw) => (raw as Map<String, dynamic>)['field'] as String)
          .toSet();
      expect(fields, <String>{
        'ping',
        'paymentLog',
        'paymentLogDetail',
        'channelConfig',
        'loginByPassword',
        'updatePaymentRemark',
      });
    });

    test('[C9] source fingerprint pins files and IR sourceHashes', () {
      final schemaHash = sha256HexOfFile(contractFile('schema.graphql'));
      expect(schemaHash, contractSourceSha256['schema.graphql']);
      for (final entry in contractSourceSha256.entries) {
        expect(sha256HexOfFile(contractFile(entry.key)), entry.value,
            reason: entry.key);
      }
      expect(
          sha256HexOfFile(contractFile('contract.ir.json')), contractIrSha256);

      final ir = readJson(contractFile('contract.ir.json'));
      final manifest = Map<String, dynamic>.from(ir['manifest'] as Map);
      final sourceHashes =
          Map<String, dynamic>.from(manifest['sourceHashes'] as Map);
      expect(sourceHashes['schema'], contractIrSourceHashes['schema']);
      expect(
          sourceHashes['apiContract'], contractIrSourceHashes['apiContract']);
      expect(sourceHashes['errorCodes'], contractIrSourceHashes['errorCodes']);
      expect(sourceHashes['config'], contractIrSourceHashes['config']);
      // schema is raw text: the recorded hash must equal the raw-file hash.
      expect(sourceHashes['schema'], 'sha256:$schemaHash');
      expect(ir['schemaHash'], contractSchemaHash);
      expect(ir['contractHash'], contractHash);
    });

    test('[C9] codegen --check passes on the checked-in contract', () async {
      final result = await _runCodegen(
        out: '${labRoot().path}${Platform.pathSeparator}lib'
            '${Platform.pathSeparator}contract',
        check: true,
      );
      expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
    });

    test('[C9] codegen --check rejects a tampered output directory', () async {
      final tamperDir = Directory(
        '${labRoot().path}${Platform.pathSeparator}build'
        '${Platform.pathSeparator}c9_tamper',
      );
      if (tamperDir.existsSync()) tamperDir.deleteSync(recursive: true);
      tamperDir.createSync(recursive: true);
      for (final file in generatedContractFile('contract-manifest.json')
          .parent
          .listSync()
          .whereType<File>()) {
        final name = file.uri.pathSegments.last;
        file.copySync('${tamperDir.path}${Platform.pathSeparator}$name');
      }
      final target =
          File('${tamperDir.path}${Platform.pathSeparator}registry.g.dart');
      target.writeAsStringSync('${target.readAsStringSync()}\n// tampered\n');

      final result = await _runCodegen(out: tamperDir.path, check: true);
      expect(result.exitCode, isNot(0), reason: '--check must fail on drift');
    });
  });
}

void labExpectManifest(Map<String, dynamic> manifest) {
  final rest = Map<String, dynamic>.from(manifest['restOperations'] as Map);
  expect(rest.keys.toSet(), <String>{'ping', 'paymentLogDetail'});

  final ping = Map<String, dynamic>.from(rest['ping'] as Map);
  expect(ping['method'], 'GET');
  expect(ping['route'], '/ping');
  expect((ping['bindings'] as List<dynamic>), isEmpty);

  final detail = Map<String, dynamic>.from(rest['paymentLogDetail'] as Map);
  expect(detail['method'], 'GET');
  expect(detail['route'], '/payment-logs/{id}');
  final bindings = (detail['bindings'] as List<dynamic>)
      .map((raw) => Map<String, dynamic>.from(raw as Map))
      .toList();
  expect(bindings, hasLength(1));
  expect(bindings.first['source'], 'Route');
  expect(bindings.first['name'], 'id');
  expect(bindings.first['wireName'], 'id');
}

Future<ProcessResult> _runCodegen({
  required String out,
  required bool check,
}) async {
  final codegenArgs = <String>[
    'tkwf_dart_client:codegen',
    '--ir',
    contractFile('contract.ir.json').path,
    '--out',
    out,
    if (check) '--check',
  ];
  final dart = Platform.environment['DART_EXECUTABLE'] ?? 'dart';
  final dartResult = await Process.run(
    dart,
    <String>['run', ...codegenArgs],
    workingDirectory: labRoot().path,
  );
  if (dartResult.exitCode == 0) return dartResult;

  // On some CI setups plain `dart run` cannot launch a package executable that
  // was resolved through Flutter (the SDK activation differs). Retry once via
  // `flutter pub run` when the failure looks Flutter-related; otherwise return
  // the original failure unchanged so the test assertions stay authoritative.
  final combined = '${dartResult.stdout}\n${dartResult.stderr}';
  if (!combined.contains('Flutter') && !combined.contains('flutter')) {
    return dartResult;
  }
  final flutter = Platform.environment['FLUTTER_EXECUTABLE'] ?? 'flutter';
  return Process.run(
    flutter,
    <String>['pub', 'run', ...codegenArgs],
    workingDirectory: labRoot().path,
  );
}
