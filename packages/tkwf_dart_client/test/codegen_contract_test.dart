// v4.10.169 (D07D §8.2): generated-contract tests.
//
// Covers:
//  - real DMP merchant IR (snapshot in fixtures/) determinism, manifest self-check,
//    and `dart analyze` of the rendered contract with zero errors;
//  - reserved-word / collision synthetic IR rendered and analyzed with zero errors;
//  - CLI generation + `--check` positive/negative paths (byte-exact drift gate);
//  - error-codes emitter validation and clientOnly exclusion from serverCodeMap;
//  - parseContractIr / renderDartContract fail-loud validation.

import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:tkwf_dart_client/codegen/emit_dart.dart';
import 'package:tkwf_dart_client/codegen/emit_error_codes.dart';
import 'package:tkwf_dart_client/codegen/ir.dart';
import 'package:tkwf_dart_client/src/generated/server_error_codes.g.dart';

import 'support/test_helpers.dart';

const String _generatorTag = 'tkwf_dart_codegen v0.1.0';

const List<String> _contractFiles = <String>[
  'contract-manifest.json',
  'enums.g.dart',
  'models.g.dart',
  'operations.g.dart',
  'query_builders.g.dart',
  'registry.g.dart',
  'services.g.dart',
  'tkwf_contract.g.dart',
];

File _irFixtureFile() => File(
      '${findFixturesDir().path}${Platform.pathSeparator}'
      'dmp-merchant-contract.ir.json',
    );

File _checkedInErrorCodes() => File(
      '${findPackageRoot().path}${Platform.pathSeparator}lib'
      '${Platform.pathSeparator}src${Platform.pathSeparator}generated'
      '${Platform.pathSeparator}server_error_codes.g.dart',
    );

File _contractsErrorCodesInput() => File(
      '${findPackageRoot().path}${Platform.pathSeparator}contracts'
      '${Platform.pathSeparator}error-codes.json',
    );

Future<ProcessResult> _runCli(List<String> args) => Process.run(
      Platform.resolvedExecutable,
      <String>['run', 'bin/codegen.dart', ...args],
      workingDirectory: findPackageRoot().path,
      stdoutEncoding: utf8,
      stderrEncoding: utf8,
    );

Future<ProcessResult> _analyze(Directory dir) => Process.run(
      Platform.resolvedExecutable,
      <String>['analyze', '--no-fatal-warnings', dir.path],
      workingDirectory: findPackageRoot().path,
      stdoutEncoding: utf8,
      stderrEncoding: utf8,
    );

String _cliOutput(ProcessResult result) =>
    '${result.stdout}\n${result.stderr}'.trim();

void _expectIrFailure(void Function() action, String expectedFragment) {
  expect(
    action,
    throwsA(
      isA<IrFormatError>().having(
        (IrFormatError e) => e.message,
        'message',
        contains(expectedFragment),
      ),
    ),
  );
}

void _expectErrorCodesFailure(String source, String expectedFragment) {
  expect(
    () => renderServerErrorCodes(source),
    throwsA(
      isA<ErrorCodesFormatError>().having(
        (ErrorCodesFormatError e) => e.message,
        'message',
        contains(expectedFragment),
      ),
    ),
  );
}

void _writeRendered(Directory dir, Map<String, String> rendered) {
  dir.createSync(recursive: true);
  for (final entry in rendered.entries) {
    File('${dir.path}${Platform.pathSeparator}${entry.key}')
        .writeAsStringSync(entry.value, flush: true);
  }
}

// ── Synthetic IR builders ────────────────────────────────────────────────────

Map<String, Object?> _arg(
  String name,
  String gqlType, {
  bool isNonNull = false,
  bool isList = false,
  String? variableType,
  bool? listElemNonNull,
}) =>
    <String, Object?>{
      'name': name,
      'gqlType': gqlType,
      'isNonNull': isNonNull,
      'isList': isList,
      'variableType': variableType ?? gqlType,
      if (listElemNonNull != null) 'listElemNonNull': listElemNonNull,
    };

Map<String, Object?> _field(
  String name,
  String gqlType, {
  bool isNonNull = false,
  bool isList = false,
  bool? listElemNonNull,
}) =>
    <String, Object?>{
      'name': name,
      'gqlType': gqlType,
      'isNonNull': isNonNull,
      'isList': isList,
      if (listElemNonNull != null) 'listElemNonNull': listElemNonNull,
    };

Map<String, Object?> _type(String name, List<Map<String, Object?>> fields,
        {String kind = 'object'}) =>
    <String, Object?>{
      'name': name,
      'kind': kind,
      'fields': fields,
    };

Map<String, Object?> _op(
  String field, {
  String kind = 'query',
  String service = 'Sample',
  List<Map<String, Object?>> args = const <Map<String, Object?>>[],
  String returnType = 'String',
  bool returnIsList = false,
  bool returnIsNonNull = true,
  bool? returnListElemNonNull,
  String? selection,
  String? exposureStatus,
}) =>
    <String, Object?>{
      'field': field,
      'kind': kind,
      'service': service,
      'args': args,
      'returnType': returnType,
      'returnIsList': returnIsList,
      'returnIsNonNull': returnIsNonNull,
      if (returnListElemNonNull != null)
        'returnListElemNonNull': returnListElemNonNull,
      'selection': selection,
      if (exposureStatus != null) 'exposureStatus': exposureStatus,
    };

Map<String, Object?> _qeField(String name, String gqlType, String family) =>
    <String, Object?>{
      'name': name,
      'gqlType': gqlType,
      'operatorFamily': family,
    };

Map<String, Object?> _qe(
  String name,
  String resolverField,
  List<String> defaultFields,
  List<Map<String, Object?>> fields,
) =>
    <String, Object?>{
      'name': name,
      'resolverField': resolverField,
      'defaultFields': defaultFields,
      'fields': fields,
    };

Map<String, Object?> _baseIr() => <String, Object?>{
      'irSchemaVersion': 1,
      'schemaVersion': 1,
      'contractHash': 'sha256:0123456789abcdef',
      'schemaHash': 'sha256:fedcba9876543210',
      'domain': 'test',
      'operations': <Map<String, Object?>>[
        _op('ping', selection: 'ok'),
      ],
      'types': <Map<String, Object?>>[
        _type('Item', <Map<String, Object?>>[
          _field('id', 'Int', isNonNull: true),
          _field('label', 'String'),
        ]),
      ],
      'enums': <Map<String, Object?>>[
        <String, Object?>{
          'name': 'Status',
          'values': <String>['ACTIVE', 'DISABLED'],
        },
      ],
      'queryableEntities': <Map<String, Object?>>[
        _qe('Item', 'items', <String>[
          'id'
        ], <Map<String, Object?>>[
          _qeField('id', 'Int', 'number'),
        ]),
      ],
    };

/// Synthetic IR exercising Dart reserved words, core/SDK type collisions,
/// model-field/member collisions and enum-member escaping.
Map<String, Object?> _reservedIr() => <String, Object?>{
      'irSchemaVersion': 1,
      'schemaVersion': 1,
      'contractHash': 'sha256:reserved-contract',
      'schemaHash': 'sha256:reserved-schema',
      'domain': 'reserved',
      'operations': <Map<String, Object?>>[
        _op(
          'class',
          service: 'class',
          args: <Map<String, Object?>>[
            _arg('class', 'String', isNonNull: true, variableType: 'String!'),
            _arg('new', 'Int'),
            _arg('cancelToken', 'String'),
            _arg(
              'children',
              'new',
              isList: true,
              variableType: '[new]',
              listElemNonNull: false,
            ),
          ],
          returnType: 'class',
          returnIsList: true,
          returnListElemNonNull: false,
          selection: 'new default',
        ),
        _op(
          'Class',
          service: 'class',
          returnType: 'class',
          selection: 'new',
        ),
        _op(
          'type',
          service: 'class',
          args: <Map<String, Object?>>[
            _arg('context', 'String', isNonNull: true, variableType: 'String!'),
            _arg('cancel', 'Int'),
          ],
          returnType: 'enum',
          selection: 'kind',
        ),
        _op('context',
            returnType: 'String',
            returnIsList: true,
            returnListElemNonNull: false),
        _op(
          'callOperation',
          returnType: 'new',
          returnIsList: true,
          returnIsNonNull: false,
          returnListElemNonNull: false,
        ),
        _op(
          'new',
          kind: 'mutation',
          args: <Map<String, Object?>>[
            _arg('input', 'Function'),
          ],
          returnType: 'Boolean',
        ),
        _op(
          'unused',
          exposureStatus: 'unexposed',
        ),
      ],
      'types': <Map<String, Object?>>[
        _type('class', <Map<String, Object?>>[
          _field('new', 'String', isNonNull: true),
          _field('default', 'Int'),
          _field('is', 'Boolean'),
          _field('Function', 'String'),
          _field('type', 'String'),
          _field('toString', 'String'),
          _field('fromJson', 'String'),
          _field('wireName', 'String'),
          _field('new_', 'String'),
          _field('classModel', 'String'),
          _field(
            'child',
            'new',
            isList: true,
            listElemNonNull: false,
          ),
          _field('enumField', 'enum', isNonNull: true),
          _field('kind', 'enum'),
        ]),
        _type('new', <Map<String, Object?>>[
          _field('value', 'String', isNonNull: true),
        ]),
        _type(
          'Function',
          <Map<String, Object?>>[
            _field('label', 'String', isNonNull: true),
          ],
          kind: 'input',
        ),
        _type(
          'type',
          <Map<String, Object?>>[
            _field('payload', 'JSON'),
          ],
          kind: 'input',
        ),
        _type('Exception', <Map<String, Object?>>[
          _field('message', 'String', isNonNull: true),
        ]),
      ],
      'enums': <Map<String, Object?>>[
        <String, Object?>{
          'name': 'enum',
          'values': <String>[
            'CLASS',
            'DEFAULT',
            'NULL',
            'VALUES',
            'NEW',
            'NAME',
            'FOO_BAR',
            'FOO__BAR',
            'TO_JSON',
            'HASH_CODE',
            'WIRE_VALUE',
            'FROM_WIRE',
            'INDEX',
            'TYPE',
          ],
        },
      ],
      'queryableEntities': <Map<String, Object?>>[
        _qe(
          'class',
          'classEntities',
          <String>['new', 'classModel', 'type', 'kind'],
          <Map<String, Object?>>[
            _qeField('new', 'String', 'string'),
            _qeField('classModel', 'String', 'string'),
            _qeField('type', 'String', 'string'),
            _qeField('kind', 'enum', 'enum'),
          ],
        ),
      ],
    };

void main() {
  group('real DMP contract fixture', () {
    late Map<String, dynamic> raw;
    late ContractIR ir;
    late Map<String, String> rendered;

    setUpAll(() {
      raw = readJsonFile(_irFixtureFile());
      ir = parseContractIr(raw);
      rendered = renderDartContract(ir);
    });

    test('parses schema DMP counts and manifest agreement', () {
      expect(ir.irSchemaVersion, 1);
      expect(ir.schemaVersion, greaterThanOrEqualTo(1));
      expect(ir.domain, 'merchant');
      expect(
        ir.contractHash,
        matches(RegExp(r'^sha256:[0-9a-f]{64}$')),
      );
      expect(ir.schemaHash, matches(RegExp(r'^sha256:[0-9a-f]{64}$')));
      expect(ir.operations, hasLength(197));
      expect(ir.types, hasLength(421));
      expect(ir.enums, hasLength(38));
      expect(ir.queryableEntities, hasLength(18));
      expect(ir.scalarWires, kDefaultScalarWires);

      final rawManifest = raw['manifest'] as Map<String, dynamic>;
      expect(rawManifest['schemaVersion'], ir.schemaVersion);
      expect(rawManifest['operationCount'], ir.operations.length);
      expect(rawManifest['typeCount'], ir.types.length);
      expect(rawManifest['enumCount'], ir.enums.length);
      expect(rawManifest['queryableEntityCount'], ir.queryableEntities.length);
      expect(
        (rawManifest['operationNames'] as List<dynamic>).toSet(),
        ir.operations.map((op) => op.field).toSet(),
      );

      expect(ir.operations.map((op) => op.field), contains('loginByPassword'));
      expect(ir.types.map((t) => t.name), contains('ActivityDefinitionDto'));
      expect(
        ir.enums.map((e) => e.name),
        contains('ActivityCategoryEnum'),
      );
      expect(
        ir.queryableEntities.map((e) => e.resolverField),
        contains('activityParticipationCount'),
      );
    });

    test('render is deterministic with pinned keys and byte-identical output',
        () {
      final second = renderDartContract(parseContractIr(raw));
      final actualKeys = rendered.keys.toList()..sort();
      final expectedKeys = _contractFiles.toList()..sort();
      expect(actualKeys, expectedKeys);
      expect(second.keys, rendered.keys);
      for (final key in rendered.keys) {
        expect(second[key], rendered[key], reason: 'non-deterministic $key');
      }
    });

    test('every generated file carries the pinned header', () {
      final expectedHeader =
          '// GENERATED — DO NOT EDIT. schemaHash=${ir.schemaHash} '
          'contractHash=${ir.contractHash} generator=$_generatorTag';
      for (final key in rendered.keys) {
        if (key == 'contract-manifest.json') continue;
        expect(
          rendered[key]!.split('\n').first,
          expectedHeader,
          reason: key,
        );
      }
      expect(
        rendered['tkwf_contract.g.dart'],
        contains("export 'services.g.dart';"),
      );
    });

    test('manifest equals IR operations/types/enums/entities', () {
      final manifest = jsonDecode(rendered['contract-manifest.json']!)
          as Map<String, dynamic>;
      expect(manifest['manifestVersion'], 1);
      expect(manifest['generator'], _generatorTag);
      expect(manifest['irSchemaVersion'], ir.irSchemaVersion);
      expect(manifest['schemaVersion'], ir.schemaVersion);
      expect(manifest['schemaHash'], ir.schemaHash);
      expect(manifest['contractHash'], ir.contractHash);
      expect(manifest['domain'], 'merchant');

      final manifestOps = (manifest['operations'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      final sortedIrFields = ir.operations.map((op) => op.field).toList()
        ..sort();
      expect(
        manifestOps.map((op) => op['field']).toList(),
        sortedIrFields,
      );
      for (final op in manifestOps) {
        final source = ir.operations
            .firstWhere((candidate) => candidate.field == op['field']);
        expect(op['kind'], source.kind);
        expect(op['service'], source.service);
        expect(op['returnType'], source.returnType);
        expect(op['returnIsList'], source.returnIsList);
        expect(op['returnIsNonNull'], source.returnIsNonNull);
        expect(
          (op['args'] as List<dynamic>).map((a) => (a as Map)['name']).toList(),
          source.args.map((a) => a.name).toList(),
        );
      }

      final manifestTypes =
          (manifest['types'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(
        manifestTypes.map((t) => t['schemaName']).toSet(),
        ir.types.map((t) => t.name).toSet(),
      );
      for (final type in manifestTypes) {
        final source = ir.types
            .firstWhere((candidate) => candidate.name == type['schemaName']);
        // D07D §5.2: helper methods and root operation types are not model fields.
        const skippedMethods = <String>{'toDto', 'toEntity', 'applyToEntity'};
        expect(
          (type['fields'] as List<dynamic>)
              .map((f) => (f as Map)['wireName'])
              .toList(),
          source.fields
              .where((f) => !skippedMethods.contains(f.name))
              .map((f) => f.name)
              .toList(),
          reason: type['schemaName'] as String,
        );
      }

      final manifestEnums =
          (manifest['enums'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(
        manifestEnums.map((e) => e['schemaName']).toSet(),
        ir.enums.map((e) => e.name).toSet(),
      );

      final manifestEntities = (manifest['queryableEntities'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      expect(
        manifestEntities.map((e) => e['schemaName']).toSet(),
        ir.queryableEntities.map((e) => e.name).toSet(),
      );
      for (final entity in manifestEntities) {
        final source = ir.queryableEntities
            .firstWhere((candidate) => candidate.name == entity['schemaName']);
        expect(entity['resolverField'], source.resolverField);
        expect(entity['defaultFields'], source.defaultFields);
      }

      final renames = manifest['dartRenames'] as Map<String, dynamic>;
      expect(renames['Exception'], 'ExceptionModel');

      // v4.10.174 (ADR159): restOperations metadata mirrors IR rest (DMP real shapes).
      final restOperations = manifest['restOperations'] as Map<String, dynamic>;
      final restOps = ir.operations.where((op) => op.rest != null).toList();
      expect(restOperations.keys.toList(),
          restOps.map((op) => op.field).toList()..sort());
      expect(restOperations.length, restOps.length);
      expect(restOps.any((op) => op.rest!.moduleKey.isNotEmpty), isTrue);
      expect(
        restOps.any(
            (op) => op.rest!.bindings.any((binding) => binding.isBodyWrapper)),
        isTrue,
      );
      for (final op in restOps) {
        final meta = restOperations[op.field] as Map<String, dynamic>;
        final rest = op.rest!;
        expect(meta['method'], rest.method);
        expect(meta['route'], rest.route);
        expect(meta['moduleKey'], rest.moduleKey);
        expect(meta['moduleDefaultPrefix'], rest.moduleDefaultPrefix);
        expect(meta['subDomain'], rest.subDomain);
        expect(meta['subDomainRoutePrefix'], rest.subDomainRoutePrefix);
        expect(
          meta['bindings'],
          rest.bindings
              .map((binding) => <String, Object?>{
                    'name': binding.name,
                    'source': binding.source,
                    'wireName': binding.wireName,
                    'isBodyWrapper': binding.isBodyWrapper,
                  })
              .toList(),
        );
      }
      expect(rendered['enums.g.dart'], contains('enum ActivityCategoryEnum'));
      expect(
        rendered['models.g.dart'],
        contains('class ExceptionModel'),
      );
      expect(
        rendered['services.g.dart'],
        contains('Future<LoginPayload> loginByPassword('),
      );
      expect(
        rendered['query_builders.g.dart'],
        contains('class ActivityParticipationCountQueryBuilder'),
      );
    });

    test('real DMP rendered contract analyzes with zero errors', () async {
      final packageRoot = findPackageRoot();
      final dir = Directory(
        '${packageRoot.path}${Platform.pathSeparator}lib'
        '${Platform.pathSeparator}__tmp_codegen_dmp_'
        '${pid}_${DateTime.now().microsecondsSinceEpoch}',
      );
      try {
        _writeRendered(dir, rendered);
        final result = await _analyze(dir);
        expect(result.exitCode, 0, reason: _cliOutput(result));
        expect(
          _cliOutput(result).contains(RegExp(r'\berror\b\s*[-•]')),
          isFalse,
          reason: _cliOutput(result),
        );
      } finally {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));

    test('generated contract compiles in a consumer package (path dependency)',
        () async {
      for (final entry in rendered.entries) {
        expect(entry.value, isNot(contains('../src/')), reason: entry.key);
      }
      final packageRoot = findPackageRoot();
      final consumer =
          Directory.systemTemp.createTempSync('tkwf_dart_consumer_');
      try {
        final contractDir = Directory(
          '${consumer.path}${Platform.pathSeparator}lib'
          '${Platform.pathSeparator}contract',
        )..createSync(recursive: true);
        _writeRendered(contractDir, rendered);
        final pubspecPath = packageRoot.path.replaceAll(r'\', '/');
        File('${consumer.path}${Platform.pathSeparator}pubspec.yaml')
            .writeAsStringSync(
          'name: tkwf_dart_consumer_test\n'
          'environment:\n'
          '  sdk: ">=3.5.0 <4.0.0"\n'
          'dependencies:\n'
          '  tkwf_dart_client:\n'
          '    path: $pubspecPath\n',
        );
        File('${consumer.path}${Platform.pathSeparator}lib'
                '${Platform.pathSeparator}main.dart')
            .writeAsStringSync(
          "import 'package:tkwf_dart_consumer_test/contract/tkwf_contract.g.dart';\n"
          '\n'
          'void main() {\n'
          '  print(tkwfContracts);\n'
          '}\n',
        );
        final pubGet = await Process.run(
          Platform.resolvedExecutable,
          const <String>['pub', 'get', '--offline'],
          workingDirectory: consumer.path,
          stdoutEncoding: utf8,
          stderrEncoding: utf8,
        );
        expect(pubGet.exitCode, 0, reason: _cliOutput(pubGet));
        final analyze = await Process.run(
          Platform.resolvedExecutable,
          const <String>['analyze', '--no-fatal-warnings', 'lib'],
          workingDirectory: consumer.path,
          stdoutEncoding: utf8,
          stderrEncoding: utf8,
        );
        final output = _cliOutput(analyze);
        expect(analyze.exitCode, 0, reason: output);
        expect(
          RegExp(r'\berror\b\s*[-•]').hasMatch(output),
          isFalse,
          reason: output,
        );
      } finally {
        if (consumer.existsSync()) consumer.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));

    test('real DMP CLI --check passes and fails on manifest tamper', () async {
      final tmp = Directory.systemTemp.createTempSync('tkwf_codegen_dmp_');
      try {
        final outDir =
            Directory('${tmp.path}${Platform.pathSeparator}contract');
        _writeRendered(outDir, rendered);
        final irPath = _irFixtureFile().path;

        final pass = await _runCli(
          <String>['--ir', irPath, '--out', outDir.path, '--check'],
        );
        expect(pass.exitCode, 0, reason: _cliOutput(pass));

        final manifestFile = File(
          '${outDir.path}${Platform.pathSeparator}contract-manifest.json',
        );
        manifestFile.writeAsStringSync(
          manifestFile.readAsStringSync().replaceFirst(
                '"manifestVersion": 1',
                '"manifestVersion": 2',
              ),
        );
        final fail = await _runCli(
          <String>['--ir', irPath, '--out', outDir.path, '--check'],
        );
        expect(fail.exitCode, 1);
        expect(_cliOutput(fail), contains('contract-manifest.json'));
      } finally {
        if (tmp.existsSync()) tmp.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));
  });

  group('reserved-word synthetic IR', () {
    late Map<String, Object?> raw;
    late Map<String, String> rendered;
    late Map<String, dynamic> manifest;

    setUpAll(() {
      raw = _reservedIr();
      rendered = renderDartContract(parseContractIr(raw));
      manifest = jsonDecode(rendered['contract-manifest.json']!)
          as Map<String, dynamic>;
    });

    test('parser skips unexposed operation markers', () {
      final parsed = parseContractIr(raw);
      expect(
        parsed.operations.map((op) => op.field),
        isNot(contains('unused')),
      );
    });

    test('renames reserved type and enum names and records dartRenames', () {
      final renames = manifest['dartRenames'] as Map<String, dynamic>;
      expect(renames, <String, String>{
        'Exception': 'ExceptionModel',
        'Function': 'FunctionModel',
        'class': 'classModel',
        'enum': 'enumModel',
        'new': 'newModel',
        'type': 'typeModel',
      });
      expect(rendered['enums.g.dart'], contains('enum enumModel {'));
      expect(rendered['models.g.dart'], contains('class classModel {'));
      expect(rendered['models.g.dart'], contains('class newModel {'));
      expect(rendered['models.g.dart'], contains('class FunctionModel {'));
      expect(rendered['models.g.dart'], contains('class typeModel {'));
      expect(
        rendered['models.g.dart'],
        contains('class ExceptionModel {'),
      );
    });

    test('escapes enum members including collisions and reserved names', () {
      final enums = rendered['enums.g.dart']!;
      expect(enums, contains("class_('CLASS')"));
      expect(enums, contains("default_('DEFAULT')"));
      expect(enums, contains("null_('NULL')"));
      expect(enums, contains("values_('VALUES')"));
      expect(enums, contains("new_('NEW')"));
      expect(enums, contains("name_('NAME')"));
      expect(enums, contains("fooBar('FOO_BAR')"));
      expect(enums, contains("fooBar_('FOO__BAR')"));
      expect(enums, contains("toJson_('TO_JSON')"));
      expect(enums, contains("hashCode_('HASH_CODE')"));
      expect(enums, contains("wireValue_('WIRE_VALUE')"));
      expect(enums, contains("fromWire_('FROM_WIRE')"));
      expect(enums, contains("index_('INDEX')"));
      expect(enums, contains("type_('TYPE')"));
    });

    test('escapes model fields and preserves wire names', () {
      final models = rendered['models.g.dart']!;
      expect(models, contains('class classModel {'));
      expect(models, contains('final String new_;'));
      expect(models, contains('final int? default_;'));
      expect(models, contains('final bool? is_;'));
      expect(models, contains('final String? Function_;'));
      expect(models, contains('final String? type_;'));
      expect(models, contains('final String? toString_;'));
      expect(models, contains('final String? fromJson_;'));
      expect(models, contains('final String? wireName_;'));
      expect(models, contains('final String? new__;'));
      expect(models, contains('final String? classModel_;'));
      expect(models, contains('final List<newModel?>? child;'));
      expect(models, contains('final enumModel enumField;'));
      expect(models, contains('final enumModel? kind;'));
      expect(models, contains("'new_': 'new'"));
      expect(models, contains("'new__': 'new_'"));
      expect(models, contains("'type_': 'type'"));
      expect(models, contains("'classModel_': 'classModel'"));
    });

    test('escapes operation constants, service methods and arguments', () {
      final operations = rendered['operations.g.dart']!;
      expect(operations, contains('static const TkwfOperation Class ='));
      expect(operations, contains('static const TkwfOperation new_ ='));
      expect(operations, contains('static const TkwfOperation type_ ='));
      expect(operations, contains("field: 'new',"));
      expect(operations, contains("field: 'class',"));
      expect(operations, contains("field: 'type',"));
      expect(operations, contains("'children': '[new]',"));

      final services = rendered['services.g.dart']!;
      expect(services, contains('class ClassService extends TkwfService {'));
      expect(services, contains('class SampleService extends TkwfService {'));
      expect(services, contains('Future<classModel> class_({'));
      expect(services, contains('Future<List<classModel?>> class__({'));
      expect(services, contains('Future<enumModel> type_({'));
      expect(services, contains('Future<List<String?>> context_({'));
      expect(services, contains('Future<List<newModel?>?> callOperation_({'));
      expect(services, contains('Future<bool> new_({'));
      expect(services, contains('required String class_,'));
      expect(services, contains('required String context,'));
      expect(services, contains('int? new_,'));
      expect(services, contains('String? cancelToken,'));
      expect(services, contains('int? cancel_,'));
      expect(services, contains('List<newModel?>? children,'));
      expect(services, contains('FunctionModel? input,'));
      expect(services, contains("'class': class_,"));
      expect(
        services,
        contains("'children': children.map((e) => e?.toJson()).toList(),"),
      );
    });

    test('escapes query builder fields and enum family type', () {
      final builders = rendered['query_builders.g.dart']!;
      expect(builders, contains('class classModelFields {'));
      expect(builders,
          contains('StringFieldOperators<classModelFields> get new_'));
      expect(builders,
          contains('StringFieldOperators<classModelFields> get type_'));
      expect(builders,
          contains('EnumFieldOperators<classModelFields, enumModel> get kind'));
      expect(
        builders,
        contains("resolverField: 'classEntities'"),
      );
      expect(rendered['registry.g.dart'],
          contains('ClassService: ClassService.new'));
      expect(rendered['registry.g.dart'], contains('classModelQueryBuilder'));
    });

    test('reserved synthetic contract analyzes with zero errors', () async {
      final packageRoot = findPackageRoot();
      final dir = Directory(
        '${packageRoot.path}${Platform.pathSeparator}lib'
        '${Platform.pathSeparator}__tmp_codegen_reserved_'
        '${pid}_${DateTime.now().microsecondsSinceEpoch}',
      );
      try {
        _writeRendered(dir, rendered);
        final result = await _analyze(dir);
        expect(result.exitCode, 0, reason: _cliOutput(result));
        expect(
          _cliOutput(result).contains(RegExp(r'\berror\b\s*[-•]')),
          isFalse,
          reason: _cliOutput(result),
        );
      } finally {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));
  });

  group('parseContractIr / renderDartContract fail-loud validation', () {
    test('accepts base IR and defaults schemaVersion to 1', () {
      final withoutSchemaVersion = _baseIr()..remove('schemaVersion');
      final parsed = parseContractIr(withoutSchemaVersion);
      expect(parsed.schemaVersion, 1);
      final rendered = renderDartContract(parsed);
      expect(rendered.keys.toSet(), _contractFiles.toSet());
      final manifest = jsonDecode(rendered['contract-manifest.json']!)
          as Map<String, dynamic>;
      expect(manifest['restOperations'], isEmpty);
    });

    test('v4.10.184: UnsignedByte maps to int / tkwfDecodeInt', () {
      final map = _baseIr();
      final itemFields = (map['types'] as List<Map<String, Object?>>)[0]
          ['fields'] as List<Map<String, Object?>>;
      itemFields.add(_field('flags', 'UnsignedByte', isNonNull: true));
      map['scalarWires'] = kDefaultScalarWires;
      final rendered = renderDartContract(parseContractIr(map));
      expect(rendered['models.g.dart']!, contains('final int flags;'));
      expect(
        rendered['models.g.dart']!,
        contains("tkwfDecodeInt(json['flags'], 'Item.flags')"),
      );
    });

    test(
        'v4.10.180: Decimal maps to String/tkwfDecodeDecimal/DecimalFieldOperators and checks scalarWires',
        () {
      final map = _baseIr();
      final itemFields = (map['types'] as List<Map<String, Object?>>)[0]
          ['fields'] as List<Map<String, Object?>>;
      itemFields.add(_field('amount', 'Decimal', isNonNull: true));
      final qeFields =
          (map['queryableEntities'] as List<Map<String, Object?>>)[0]['fields']
              as List<Map<String, Object?>>;
      qeFields.add(_qeField('amount', 'Decimal', 'decimal'));
      map['scalarWires'] = kDefaultScalarWires;

      final ir = parseContractIr(map);
      expect(ir.scalarWires, kDefaultScalarWires);
      final rendered = renderDartContract(ir);
      final models = rendered['models.g.dart']!;
      expect(models, contains('final String amount;'));
      expect(
        models,
        contains("tkwfDecodeDecimal(json['amount'], 'Item.amount')"),
      );
      expect(
        rendered['query_builders.g.dart']!,
        contains(
          'DecimalFieldOperators<ItemFields> get amount',
        ),
      );

      // Mismatch vs scalarWires fails loud.
      qeFields[1]['operatorFamily'] = 'number';
      _expectIrFailure(() => renderDartContract(parseContractIr(map)),
          'operatorFamily "number" 与 scalarWires 不一致');

      // Missing key / invalid value in scalarWires fail at parse time.
      final missingWires = Map<String, Object?>.from(kDefaultScalarWires)
        ..remove('Decimal');
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['scalarWires'] = missingWires),
        '缺少已知标量 "Decimal"',
      );
      final missingUnsignedByte = Map<String, Object?>.from(kDefaultScalarWires)
        ..remove('UnsignedByte');
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['scalarWires'] = missingUnsignedByte),
        '缺少已知标量 "UnsignedByte"',
      );
      final invalid = _baseIr()
        ..['scalarWires'] = <String, Object?>{
          ...kDefaultScalarWires,
          'Decimal': 'float',
        };
      _expectIrFailure(
          () => parseContractIr(invalid), 'scalarWires.Decimal 非法');

      // Legacy IR without scalarWires falls back to same default table.
      final legacy = _baseIr();
      expect(parseContractIr(legacy).scalarWires, isNull);
      expect(
        renderDartContract(parseContractIr(legacy))['query_builders.g.dart']!,
        contains('NumberFieldOperators<ItemFields> get id'),
      );
    });

    test(
        'v4.10.174: parses rest metadata, emits restOperations, rejects bad method/source',
        () {
      Map<String, Object?> withRest(Map<String, Object?> rest) {
        final map = _baseIr();
        final operations = map['operations'] as List<Map<String, Object?>>;
        operations[0]['rest'] = rest;
        return map;
      }

      final parsed = parseContractIr(withRest(<String, Object?>{
        'method': ' post ',
        'route': '/items/{id}',
        'moduleKey': 'Items',
        'moduleDefaultPrefix': 'items',
        'subDomain': 'tenant',
        'subDomainRoutePrefix': 't',
        'exposed': true,
        'bindings': <Map<String, Object?>>[
          <String, Object?>{
            'name': 'id',
            'source': 'route',
            'wireName': 'id',
            'isBodyWrapper': false,
          },
          <String, Object?>{
            'name': 'input',
            'source': 'Body',
            'wireName': 'request',
            'isBodyWrapper': false,
          },
        ],
      }));
      expect(parsed.operations.single.rest!.method, 'POST');
      expect(parsed.operations.single.rest!.bindings.first.source, 'Route');
      final manifest =
          jsonDecode(renderDartContract(parsed)['contract-manifest.json']!)
              as Map<String, dynamic>;
      expect(manifest['restOperations'], <String, Object?>{
        'ping': <String, Object?>{
          'method': 'POST',
          'route': '/items/{id}',
          'moduleKey': 'Items',
          'moduleDefaultPrefix': 'items',
          'subDomain': 'tenant',
          'subDomainRoutePrefix': 't',
          'bindings': <Map<String, Object?>>[
            <String, Object?>{
              'name': 'id',
              'source': 'Route',
              'wireName': 'id',
              'isBodyWrapper': false,
            },
            <String, Object?>{
              'name': 'input',
              'source': 'Body',
              'wireName': 'request',
              'isBodyWrapper': false,
            },
          ],
        },
      });

      _expectIrFailure(
        () => parseContractIr(withRest(<String, Object?>{
          'method': 'PROPFIND',
          'route': '/items',
          'moduleKey': '',
          'moduleDefaultPrefix': '',
          'bindings': <Map<String, Object?>>[],
        })),
        'REST 方法',
      );
      _expectIrFailure(
        () => parseContractIr(withRest(<String, Object?>{
          'method': 'GET',
          'route': '/items',
          'moduleKey': '',
          'moduleDefaultPrefix': '',
          'bindings': <Map<String, Object?>>[
            <String, Object?>{
              'name': 'q',
              'source': 'Header',
              'wireName': 'q',
              'isBodyWrapper': false,
            },
          ],
        })),
        'source',
      );
    });

    test('rejects unsupported irSchemaVersion and invalid schemaVersion', () {
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['irSchemaVersion'] = 2),
        'irSchemaVersion 必须为 1',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()..remove('irSchemaVersion')),
        'IR.irSchemaVersion',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['schemaVersion'] = 0),
        'schemaVersion 非法',
      );
      _expectIrFailure(
        () => parseContractIr(<String, Object?>{}),
        'IR.irSchemaVersion',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()..remove('contractHash')),
        'contractHash',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()..remove('schemaHash')),
        'schemaHash',
      );
      _expectIrFailure(
        () => parseContractIr(<String>[]),
        'IR root',
      );
    });

    test('rejects non-int schemaVersion and missing/non-string domain (m-10)',
        () {
      for (final bad in <Object>['1', 1.5, true, <String, Object?>{}]) {
        _expectIrFailure(
          () => parseContractIr(_baseIr()..['schemaVersion'] = bad),
          'IR.schemaVersion: expected int',
        );
      }
      _expectIrFailure(
        () => parseContractIr(_baseIr()..remove('domain')),
        'IR.domain',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['domain'] = 7),
        'IR.domain',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['domain'] = ''),
        'IR.domain',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping', args: <Map<String, Object?>>[
              _arg('x', 'String')..['defaultValue'] = 3,
            ]),
          ]),
        'defaultValue: expected String?',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping', args: <Map<String, Object?>>[
              _arg('x', 'String')..['defaultValue'] = '   ',
            ]),
          ]),
        'defaultValue: must be a non-empty string',
      );
    });

    test('rejects leading-underscore GraphQL names in every IR position (m-6)',
        () {
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('_ping', selection: 'ok'),
          ])),
        'IR 操作 名称 "_ping" 不能以下划线开头',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping', service: '_Svc', selection: 'ok'),
          ])),
        'IR 操作 "ping" 服务 名称 "_Svc" 不能以下划线开头',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping',
                args: <Map<String, Object?>>[
                  _arg('_x', 'String'),
                ],
                selection: 'ok'),
          ])),
        'IR 操作 "ping" 参数 名称 "_x" 不能以下划线开头',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['types'] = <Map<String, Object?>>[
            _type('Item', <Map<String, Object?>>[
              _field('id', 'Int', isNonNull: true),
              _field('_secret', 'String'),
            ]),
          ]
          ..['queryableEntities'] = <Map<String, Object?>>[])),
        'IR 类型 "Item" 字段 名称 "_secret" 不能以下划线开头',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{
              'name': '_Status',
              'values': <String>['A'],
            },
          ]
          ..['queryableEntities'] = <Map<String, Object?>>[])),
        'IR 枚举 名称 "_Status" 不能以下划线开头',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', '_items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
          ])),
        'IR 可查询实体 "Item" resolver 名称 "_items" 不能以下划线开头',
      );
    });

    test('rejects empty/all-unexposed operations and invalid op payloads', () {
      _expectIrFailure(
        () => parseContractIr(_baseIr()..['operations'] = <Object?>[]),
        'operations 为空',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('hidden', exposureStatus: 'unexposed'),
          ]),
        '过滤 unexposed 后无可用操作',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping'),
            _op('ping'),
          ]),
        '重复操作 field',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping', kind: 'subscription'),
          ]),
        'kind 非法',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping', args: <Map<String, Object?>>[
              _arg('a', 'String'),
              _arg('a', 'Int'),
            ]),
          ]),
        '重复参数',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping', args: <Map<String, Object?>>[
              _arg('a', 'String', variableType: 'String!'),
            ])
              ..['variableTypes'] = <String, Object?>{'a': 'Int'},
          ]),
        'variableType 冲突',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['operations'] = <Map<String, Object?>>[
            _op('ping')..['exposureStatus'] = 7,
          ]),
        'exposureStatus',
      );
    });

    test('rejects duplicate/invalid types, enums and queryable entities', () {
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['types'] = <Map<String, Object?>>[
            _type('Item', <Map<String, Object?>>[]),
            _type('Item', <Map<String, Object?>>[]),
          ]),
        '重复类型',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['types'] = <Map<String, Object?>>[
            _type('Item', <Map<String, Object?>>[], kind: 'union'),
          ]),
        'kind 非法',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['types'] = <Map<String, Object?>>[
            _type('Item', <Map<String, Object?>>[
              _field('id', 'Int'),
              _field('id', 'String'),
            ]),
          ]),
        '存在重复字段',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{
              'name': 'Status',
              'values': <String>['A']
            },
            <String, Object?>{
              'name': 'Status',
              'values': <String>['B']
            },
          ]),
        '重复枚举',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{
              'name': 'Item',
              'values': <String>['A']
            },
          ]),
        '同时被类型和枚举使用',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{'name': 'Status', 'values': <String>[]},
          ]),
        'values 为空',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{
              'name': 'Status',
              'values': <String>['OK'],
            },
          ]
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'MissingStatus', 'enum'),
            ]),
          ]),
        '不是已知枚举',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{
              'name': 'Status',
              'values': <String>['bad-value'],
            },
          ]),
        '成员值非法',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['enums'] = <Map<String, Object?>>[
            <String, Object?>{
              'name': 'Status',
              'values': <String>['OK', 'OK'],
            },
          ]),
        '重复成员值',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
            _qe('Item', 'other', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
          ]),
        '重复可查询实体',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Missing', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
          ]),
        '不在 types 中',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
          ]),
        '缺少 defaultFields',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id',
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
          ]),
        'defaultFields 重复',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>['id'], <Map<String, Object?>>[]),
          ]),
        'fields 为空',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
              _qeField('id', 'String', 'string'),
            ]),
          ]),
        '存在重复字段',
      );
      _expectIrFailure(
        () => parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'uuid'),
            ]),
          ]),
        'operatorFamily 非法',
      );
    });

    test('emitter rejects invalid GraphQL identifiers and unbacked fields', () {
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['types'] = <Map<String, Object?>>[
            _type('Bad-Name', <Map<String, Object?>>[
              _field('id', 'Int', isNonNull: true),
            ]),
          ]
          ..['queryableEntities'] = <Map<String, Object?>>[])),
        '名称 "Bad-Name" 非法',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['types'] = <Map<String, Object?>>[
            _type('_Hidden', <Map<String, Object?>>[
              _field('id', 'Int', isNonNull: true),
            ]),
          ]
          ..['queryableEntities'] = <Map<String, Object?>>[])),
        '不能以下划线开头',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('missing', 'Int', 'number'),
            ]),
          ])),
        'defaultFields 含未声明字段 "id"',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'id'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
              _qeField('missing', 'Int', 'number'),
            ]),
          ])),
        '字段 "missing" 不在类型定义中',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'label'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
            ]),
          ])),
        'defaultFields 含未声明字段',
      );
      _expectIrFailure(
        () => renderDartContract(parseContractIr(_baseIr()
          ..['queryableEntities'] = <Map<String, Object?>>[
            _qe('Item', 'items', <String>[
              'label'
            ], <Map<String, Object?>>[
              _qeField('id', 'Int', 'number'),
              _qeField('label', 'String', 'string'),
            ]),
          ]
          ..['types'] = <Map<String, Object?>>[
            _type('Item', <Map<String, Object?>>[
              _field('id', 'Int', isNonNull: true),
            ]),
          ])),
        'defaultFields 字段 "label" 不在类型定义中',
      );
    });
  });

  group('return list element nullability and interface types', () {
    Map<String, Object?> raw() => <String, Object?>{
          'irSchemaVersion': 1,
          'schemaVersion': 1,
          'contractHash': 'sha256:list-interface',
          'schemaHash': 'sha256:list-interface',
          'domain': 'listtest',
          'operations': <Map<String, Object?>>[
            _op('nullableItems',
                service: 'ListTest', returnType: 'Item', returnIsList: true),
            _op('requiredItems',
                service: 'ListTest',
                returnType: 'Item',
                returnIsList: true,
                returnListElemNonNull: true),
            _op('payables',
                service: 'ListTest',
                returnType: 'Payable',
                returnIsList: true,
                returnListElemNonNull: true),
          ],
          'types': <Map<String, Object?>>[
            _type('Item', <Map<String, Object?>>[
              _field('id', 'Int', isNonNull: true),
            ]),
            _type(
                'Payable',
                <Map<String, Object?>>[
                  _field('amount', 'Decimal', isNonNull: true),
                ],
                kind: 'interface'),
          ],
          'enums': <Map<String, Object?>>[],
          'queryableEntities': <Map<String, Object?>>[],
        };

    test('renders [T] as List<T?> and [T!] as List<T> with matching decoders',
        () {
      final rendered = renderDartContract(parseContractIr(raw()));
      final services = rendered['services.g.dart']!;
      expect(services, contains('Future<List<Item?>> nullableItems({'));
      expect(services, contains('Future<List<Item>> requiredItems({'));
      expect(services, contains('Future<List<Payable>> payables({'));
      expect(
        services,
        contains('tkwfDecodeListOf<Item?>(data, \'nullableItems\', '
            '(item, itemPath) => item == null ? null : Item.fromJson('),
      );
      expect(
        services,
        contains('tkwfDecodeListOf<Item>(data, \'requiredItems\', '
            '(item, itemPath) => Item.fromJson('),
      );
      final models = rendered['models.g.dart']!;
      expect(models, contains('class Payable {'));
      expect(models, contains('final String amount;'));
      expect(
        models,
        contains("tkwfDecodeDecimal(json['amount'], 'Payable.amount')"),
      );
      final manifest = jsonDecode(rendered['contract-manifest.json']!)
          as Map<String, dynamic>;
      final payable = (manifest['types'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .singleWhere((t) => t['schemaName'] == 'Payable');
      expect(payable['kind'], 'interface');
    });

    test('rendered list/interface contract analyzes with zero errors',
        () async {
      final rendered = renderDartContract(parseContractIr(raw()));
      final packageRoot = findPackageRoot();
      final dir = Directory(
        '${packageRoot.path}${Platform.pathSeparator}lib'
        '${Platform.pathSeparator}__tmp_codegen_list_'
        '${pid}_${DateTime.now().microsecondsSinceEpoch}',
      );
      try {
        _writeRendered(dir, rendered);
        final result = await _analyze(dir);
        expect(result.exitCode, 0, reason: _cliOutput(result));
        expect(
          _cliOutput(result).contains(RegExp(r'\berror\b\s*[-•]')),
          isFalse,
          reason: _cliOutput(result),
        );
      } finally {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));
  });

  group('defaultValue arguments and registry error codes (m-10, N-4)', () {
    Map<String, Object?> raw() => <String, Object?>{
          'irSchemaVersion': 1,
          'schemaVersion': 1,
          'contractHash': 'sha256:defaults',
          'schemaHash': 'sha256:defaults',
          'domain': 'defaults',
          'operations': <Map<String, Object?>>[
            _op(
              'greet',
              service: 'Defaults',
              args: <Map<String, Object?>>[
                _arg('limit', 'Int', isNonNull: true, variableType: 'Int')
                  ..['defaultValue'] = '10',
                _arg('label', 'String', variableType: 'String')
                  ..['defaultValue'] = 'hi',
                _arg('name', 'String',
                    isNonNull: true, variableType: 'String!'),
              ],
              selection: 'ok',
            ),
          ],
          'types': <Map<String, Object?>>[],
          'enums': <Map<String, Object?>>[],
          'queryableEntities': <Map<String, Object?>>[],
          'errorCodes': <Map<String, Object?>>[
            <String, Object?>{
              'name': 'CustomThing',
              'code': 'CUSTOM_THING',
              'category': 'business',
              'description': 'consumer code',
              'defaultHandling': 'showMessage',
              'clientOnly': false,
            },
            <String, Object?>{
              'name': 'AuthKnown',
              'code': 'AUTH_FAILED',
              'category': 'auth',
              'description': '',
              'defaultHandling': 'showMessage',
              'clientOnly': false,
            },
          ],
        };

    test('defaultValue makes leading args optional and omits null', () async {
      final ir = parseContractIr(raw());
      expect(ir.operations.single.args.first.defaultValue, '10');
      final rendered = renderDartContract(ir);
      final services = rendered['services.g.dart']!;
      expect(
        services,
        contains(
          '  Future<String> greet({\n'
          '    int? limit,\n'
          '    String? label,\n'
          '    required String name,\n'
          '    TkwfCallOptions? options,\n'
          '  }) {',
        ),
      );
      expect(services, contains("if (limit != null) 'limit': limit,"));
      expect(services, contains("if (label != null) 'label': label,"));
      expect(services, contains("'name': name,"));
      final manifest = jsonDecode(rendered['contract-manifest.json']!)
          as Map<String, dynamic>;
      final ops = (manifest['operations'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      final greet = ops.singleWhere((o) => o['field'] == 'greet');
      final args =
          (greet['args'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(
          args.firstWhere((a) => a['name'] == 'limit')['defaultValue'], '10');

      final packageRoot = findPackageRoot();
      final dir = Directory(
        '${packageRoot.path}${Platform.pathSeparator}lib'
        '${Platform.pathSeparator}__tmp_codegen_defaults_'
        '${pid}_${DateTime.now().microsecondsSinceEpoch}',
      );
      try {
        _writeRendered(dir, rendered);
        final result = await _analyze(dir);
        expect(result.exitCode, 0, reason: _cliOutput(result));
      } finally {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));

    test('registry appends consumer error codes not in TkwfErrorCodes (N-4)',
        () {
      final rendered = renderDartContract(parseContractIr(raw()));
      final registry = rendered['registry.g.dart']!;
      expect(registry, contains('clientErrorCodes: const <String>['));
      expect(registry, contains('...TkwfErrorCodes.all,'));
      expect(registry, contains("'CUSTOM_THING',"));
      expect(registry, isNot(contains("'AUTH_FAILED',")));

      final withoutCodes =
          renderDartContract(parseContractIr(raw()..remove('errorCodes')));
      expect(
        withoutCodes['registry.g.dart']!,
        contains('clientErrorCodes: TkwfErrorCodes.all,'),
      );

      _expectIrFailure(
        () => parseContractIr(raw()
          ..['errorCodes'] = <Map<String, Object?>>[
            <String, Object?>{'name': 'A', 'code': 'DUP'},
            <String, Object?>{'name': 'B', 'code': 'DUP'},
          ]),
        '重复错误码',
      );
    });

    test(
        'TkwfContractErrorCodes rendered only for category consumer codes, ASCII sorted, fail-loud on collisions',
        () async {
      Map<String, Object?> withConsumerCodes(List<String> codes) {
        final data = raw();
        data['errorCodes'] = <Map<String, Object?>>[
          for (final code in codes)
            <String, Object?>{
              'name': code,
              'code': code,
              'category': 'consumer',
              'description': 'open business code',
              'defaultHandling': 'showMessage',
              'clientOnly': false,
            },
        ];
        return data;
      }

      final rendered =
          renderDartContract(parseContractIr(withConsumerCodes(<String>[
        'ROLE_DENIED',
        'ACCOUNT_FROZEN',
      ])));
      final registry = rendered['registry.g.dart']!;
      expect(
        registry,
        contains(
          'class TkwfContractErrorCodes {\n'
          '  TkwfContractErrorCodes._();\n'
          "  static const String accountFrozen = 'ACCOUNT_FROZEN';\n"
          "  static const String roleDenied = 'ROLE_DENIED';\n"
          '  static const List<String> all = <String>[\n'
          '    accountFrozen,\n'
          '    roleDenied,\n'
          '  ];\n'
          '}',
        ),
      );

      final reversed =
          renderDartContract(parseContractIr(withConsumerCodes(<String>[
        'ACCOUNT_FROZEN',
        'ROLE_DENIED',
      ])));
      expect(reversed['registry.g.dart'], registry);

      final withoutCodes =
          renderDartContract(parseContractIr(raw()..remove('errorCodes')));
      expect(
        withoutCodes['registry.g.dart'],
        isNot(contains('TkwfContractErrorCodes')),
      );

      final bads = <List<String>, String>{
        <String>['ROLE-DENIED']: 'SCREAMING_SNAKE_CASE',
        <String>['ROLE_DENIED', 'ROLE_DENIED']: '重复',
        <String>['A1', 'A_1']: '派生成员名冲突',
        <String>['CLASS']: '保留字或固定成员',
        <String>['ALL']: '保留字或固定成员',
        <String>['TO_STRING']: '保留字或固定成员',
        <String>['HASH_CODE']: '保留字或固定成员',
        <String>['RUNTIME_TYPE']: '保留字或固定成员',
        <String>['NO_SUCH_METHOD']: '保留字或固定成员',
        <String>['SERVER_CODE_MAP']: '保留字或固定成员',
      };
      for (final entry in bads.entries) {
        _expectIrFailure(
          () =>
              renderDartContract(parseContractIr(withConsumerCodes(entry.key))),
          entry.value,
        );
      }

      final topCollision = withConsumerCodes(<String>['ROLE_DENIED']);
      (topCollision['types'] as List<Object?>).add(<String, Object?>{
        'name': 'TkwfContractErrorCodes',
        'kind': 'object',
        'fields': <Map<String, Object?>>[
          <String, Object?>{
            'name': 'id',
            'gqlType': 'String',
            'isNonNull': true,
            'isList': false,
            'isScalar': false,
          },
        ],
      });
      _expectIrFailure(
        () => renderDartContract(parseContractIr(topCollision)),
        'TkwfContractErrorCodes',
      );

      // Real Dart analysis of the rendered consumer-codes contract.
      final packageRoot = findPackageRoot();
      final dir = Directory(
        '${packageRoot.path}${Platform.pathSeparator}lib'
        '${Platform.pathSeparator}__tmp_codegen_consumer_codes_'
        '${pid}_${DateTime.now().microsecondsSinceEpoch}',
      );
      try {
        _writeRendered(dir, rendered);
        final result = await _analyze(dir);
        expect(result.exitCode, 0, reason: _cliOutput(result));
      } finally {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));
  });

  group('codegen CLI contract', () {
    late Directory tmp;
    late String irPath;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('tkwf_dart_codegen_cli_');
      irPath = '${tmp.path}${Platform.pathSeparator}contract.ir.json';
      File(irPath).writeAsStringSync(jsonEncode(_baseIr()));
    });

    tearDown(() {
      if (tmp.existsSync()) tmp.deleteSync(recursive: true);
    });

    test('generates byte-exact files and --check passes', () async {
      final outDir = Directory('${tmp.path}${Platform.pathSeparator}contract');
      final gen = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path],
      );
      expect(gen.exitCode, 0, reason: _cliOutput(gen));

      final expected = renderDartContract(
        parseContractIr(readJsonFile(File(irPath))),
      );
      final actualFiles = outDir
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last)
          .toSet();
      expect(actualFiles, expected.keys.toSet());
      for (final entry in expected.entries) {
        final bytes = File(
          '${outDir.path}${Platform.pathSeparator}${entry.key}',
        ).readAsBytesSync();
        expect(bytes, utf8.encode(entry.value), reason: entry.key);
      }

      final check = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(check.exitCode, 0, reason: _cliOutput(check));
      expect(_cliOutput(check), contains('8 个文件一致'));

      // Non-generated files are ignored by the --check extra-file detector.
      File('${outDir.path}${Platform.pathSeparator}README.md')
          .writeAsStringSync('not generated');
      final checkWithExtraMd = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(checkWithExtraMd.exitCode, 0,
          reason: _cliOutput(checkWithExtraMd));
    }, timeout: const Timeout(Duration(minutes: 2)));

    test(
        '--check fails on drift, CRLF drift, missing file, extra .g.dart and tampered manifest',
        () async {
      final outDir = Directory('${tmp.path}${Platform.pathSeparator}contract');
      await _runCli(<String>['--ir', irPath, '--out', outDir.path]);

      final models = File(
        '${outDir.path}${Platform.pathSeparator}models.g.dart',
      );
      final originalModels = models.readAsStringSync();

      models.writeAsStringSync('$originalModels// drift\n');
      final drift = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(drift.exitCode, 1);
      expect(_cliOutput(drift), contains('漂移 models.g.dart'));

      models.writeAsStringSync(originalModels.replaceAll('\n', '\r\n'));
      final crlf = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(crlf.exitCode, 1);
      expect(_cliOutput(crlf), contains('漂移 models.g.dart'));
      models.writeAsStringSync(originalModels);

      final enums = File(
        '${outDir.path}${Platform.pathSeparator}enums.g.dart',
      );
      final originalEnums = enums.readAsStringSync();
      enums.deleteSync();
      final missing = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(missing.exitCode, 1);
      expect(_cliOutput(missing), contains('缺失 enums.g.dart'));
      enums.writeAsStringSync(originalEnums);

      final extra = File(
        '${outDir.path}${Platform.pathSeparator}stale.g.dart',
      );
      extra.writeAsStringSync(
        '// GENERATED — DO NOT EDIT. generator=tkwf_dart_codegen v0.1.0\n'
        '// stale\n',
      );
      final unexpected = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(unexpected.exitCode, 1);
      expect(_cliOutput(unexpected), contains('多余文件 stale.g.dart'));
      extra.deleteSync();

      final nestedStale = File(
        '${outDir.path}${Platform.pathSeparator}legacy'
        '${Platform.pathSeparator}deep${Platform.pathSeparator}old.g.dart',
      )..createSync(recursive: true);
      nestedStale.writeAsStringSync(
        '// GENERATED — DO NOT EDIT. generator=tkwf_dart_codegen v0.1.0\n'
        '// stale nested\n',
      );
      final nestedUnexpected = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(nestedUnexpected.exitCode, 1);
      expect(
        _cliOutput(nestedUnexpected),
        contains('多余文件 legacy/deep/old.g.dart'),
      );
      // Write mode cleans stale generated artifacts recursively and reports.
      final cleaned = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path],
      );
      expect(cleaned.exitCode, 0, reason: _cliOutput(cleaned));
      expect(_cliOutput(cleaned), contains('已清理过期生成物'));
      expect(_cliOutput(cleaned), contains('legacy/deep/old.g.dart'));
      expect(nestedStale.existsSync(), isFalse);

      // N-1: foreign .g.dart files without this generator's ownership marker
      // are never deleted by write-mode cleanup; the run fails loud and leaves
      // the file for --check to report as unexpected.
      final foreign = File(
        '${outDir.path}${Platform.pathSeparator}foreign.g.dart',
      )..writeAsStringSync('// generated by another tool\n');
      final blocked = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path],
      );
      expect(blocked.exitCode, 1);
      expect(_cliOutput(blocked), contains('非本生成器'));
      expect(foreign.existsSync(), isTrue);
      final checkForeign = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(checkForeign.exitCode, 1);
      expect(_cliOutput(checkForeign), contains('多余文件 foreign.g.dart'));
      foreign.deleteSync();

      final manifest = File(
        '${outDir.path}${Platform.pathSeparator}contract-manifest.json',
      );
      final originalManifest = manifest.readAsStringSync();
      manifest.writeAsStringSync(
        originalManifest.replaceFirst(
          '"manifestVersion": 1',
          '"manifestVersion": 9',
        ),
      );
      final tampered = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(tampered.exitCode, 1);
      expect(_cliOutput(tampered), contains('漂移 contract-manifest.json'));
      manifest.writeAsStringSync(originalManifest);

      final ok = await _runCli(
        <String>['--ir', irPath, '--out', outDir.path, '--check'],
      );
      expect(ok.exitCode, 0, reason: _cliOutput(ok));
    }, timeout: const Timeout(Duration(minutes: 2)));

    test('--check fails when output directory is missing', () async {
      final missingDir = '${tmp.path}${Platform.pathSeparator}does-not-exist';
      final result = await _runCli(
        <String>['--ir', irPath, '--out', missingDir, '--check'],
      );
      expect(result.exitCode, 1);
      expect(_cliOutput(result), contains('输出目录不存在'));
    });

    test('rejects invalid CLI options and inputs with exit 1', () async {
      final outDir = '${tmp.path}${Platform.pathSeparator}out';
      final cases = <(List<String>, String)>[
        (
          <String>['--ir', irPath, '--out', outDir, '--bogus'],
          '未知选项 --bogus',
        ),
        (
          <String>['positional'],
          '未知参数 "positional"',
        ),
        (
          <String>['--ir', irPath, '--ir', irPath, '--out', outDir],
          '选项 --ir 重复指定',
        ),
        (
          <String>['--ir', irPath, '--out', outDir, '--check', '--check'],
          '选项 --check 重复指定',
        ),
        (
          <String>['--ir', irPath, '--out'],
          '缺少取值',
        ),
        (
          <String>['--ir', irPath, '--out', '--check'],
          '缺少有效取值',
        ),
        (
          <String>['--ir', irPath],
          '缺少必需选项 --out',
        ),
        (
          <String>['--ir', '${tmp.path}/missing.ir.json', '--out', outDir],
          'IR 文件不存在',
        ),
      ];
      for (final entry in cases) {
        final result = await _runCli(entry.$1);
        expect(result.exitCode, 1, reason: entry.$1.join(' '));
        expect(
          _cliOutput(result),
          contains(entry.$2),
          reason: entry.$1.join(' '),
        );
      }

      final malformed = File('${tmp.path}${Platform.pathSeparator}bad.json');
      malformed.writeAsStringSync('{ not json');
      final badJson = await _runCli(
        <String>['--ir', malformed.path, '--out', outDir],
      );
      expect(badJson.exitCode, 1);
      expect(_cliOutput(badJson), contains('不是合法 JSON'));

      final emptyOps = File('${tmp.path}${Platform.pathSeparator}empty.json');
      emptyOps.writeAsStringSync(
          jsonEncode(_baseIr()..['operations'] = <Object?>[]));
      final badIr = await _runCli(
        <String>['--ir', emptyOps.path, '--out', outDir],
      );
      expect(badIr.exitCode, 1);
      expect(_cliOutput(badIr), contains('operations 为空'));
    }, timeout: const Timeout(Duration(minutes: 2)));
  });

  group('error-codes emitter and CLI', () {
    test('checked-in server_error_codes.g.dart matches emitter output', () {
      final input = _contractsErrorCodesInput();
      final rendered = renderServerErrorCodes(input.readAsStringSync());
      final checkedIn = _checkedInErrorCodes();
      expect(
        checkedIn.readAsBytesSync(),
        utf8.encode(rendered),
        reason: 'regenerate with: dart run tkwf_dart_client:codegen '
            'error-codes --input contracts/error-codes.json '
            '--out lib/src/generated/server_error_codes.g.dart',
      );
      expect(rendered, contains('codeCount=16'));
      expect(rendered,
          contains("static const String networkError = 'NETWORK_ERROR';"));
      expect(
        TkwfServerErrorCodes.serverCodeMap.containsKey('NETWORK_ERROR'),
        isFalse,
      );
      expect(TkwfServerErrorCodes.all, contains('NETWORK_ERROR'));
      expect(
        TkwfServerErrorCodes.serverCodeMap['AUTH_FAILED'],
        'AUTH_FAILED',
      );
    });

    test('clientOnly entries stay in all but never in serverCodeMap', () {
      final source = jsonEncode(<String, Object?>{
        'schemaVersion': 2,
        'codes': <Map<String, Object?>>[
          <String, Object?>{
            'name': 'AlphaOne',
            'code': 'ALPHA_ONE',
            'clientOnly': false,
          },
          <String, Object?>{
            'name': 'BetaClient',
            'code': 'BETA_CLIENT',
            'clientOnly': true,
          },
          <String, Object?>{'name': 'Gamma', 'code': 'GAMMA'},
        ],
      });
      final rendered = renderServerErrorCodes(source);
      expect(rendered, contains('codeCount=3'));
      expect(rendered, contains("static const String alphaOne = 'ALPHA_ONE';"));
      expect(rendered,
          contains("static const String betaClient = 'BETA_CLIENT';"));
      expect(rendered, contains("static const String gamma = 'GAMMA';"));

      final allStart = rendered.indexOf('static const List<String> all');
      final mapStart = rendered.indexOf(
        'static const Map<String, String> serverCodeMap',
      );
      expect(allStart, greaterThan(0));
      expect(mapStart, greaterThan(allStart));
      final allSection = rendered.substring(allStart, mapStart);
      final mapSection = rendered.substring(mapStart);
      expect(allSection, contains("'ALPHA_ONE',"));
      expect(allSection, contains("'BETA_CLIENT',"));
      expect(allSection, contains("'GAMMA',"));
      expect(mapSection, contains("'ALPHA_ONE': 'ALPHA_ONE',"));
      expect(mapSection, contains("'GAMMA': 'GAMMA',"));
      expect(mapSection, isNot(contains('BETA_CLIENT')));
    });

    test('rejects malformed error-codes inputs fail-loud', () {
      String jsonWithCodes(List<Object?> codes) => jsonEncode(<String, Object?>{
            'schemaVersion': 2,
            'codes': codes,
          });

      _expectErrorCodesFailure('{ not json', '不是合法 JSON');
      _expectErrorCodesFailure('[]', '根节点必须为对象');
      _expectErrorCodesFailure(
        jsonEncode(<String, Object?>{'schemaVersion': 0, 'codes': <Object?>[]}),
        'schemaVersion 非法',
      );
      _expectErrorCodesFailure(
        jsonEncode(<String, Object?>{
          'schemaVersion': 'two',
          'codes': <Object?>[],
        }),
        'schemaVersion 非法',
      );
      _expectErrorCodesFailure(
        jsonEncode(<String, Object?>{'codes': <Object?>[]}),
        'codes 为空',
      );
      _expectErrorCodesFailure(
        jsonEncode(<String, Object?>{
          'codes': <Object?>['not-map']
        }),
        '必须为对象',
      );
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{'name': '', 'code': 'A'},
        ]),
        'name',
      );
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{'name': 'A', 'code': 'lower_case'},
        ]),
        'UPPER_SNAKE_CASE',
      );
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{'name': '1Bad', 'code': 'A'},
        ]),
        '不是合法标识符',
      );
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{'name': 'Dup', 'code': 'ONE'},
          <String, Object?>{'name': 'Dup', 'code': 'TWO'},
        ]),
        '重复 name',
      );
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{'name': 'One', 'code': 'SAME'},
          <String, Object?>{'name': 'Two', 'code': 'SAME'},
        ]),
        '重复 code',
      );
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{
            'name': 'Client',
            'code': 'CLIENT',
            'clientOnly': 'true',
          },
        ]),
        'clientOnly 必须为 bool',
      );
      for (final reservedName in <String>['All', 'Class', 'HashCode', 'Type']) {
        _expectErrorCodesFailure(
          jsonWithCodes(<Object?>[
            <String, Object?>{'name': reservedName, 'code': 'RSV'},
          ]),
          '保留/冲突名',
        );
      }
      _expectErrorCodesFailure(
        jsonWithCodes(<Object?>[
          <String, Object?>{'name': 'Alpha', 'code': 'ONE'},
          <String, Object?>{'name': 'alpha', 'code': 'TWO'},
        ]),
        '常量名',
      );
    });

    test('CLI error-codes --check passes on checked-in file and fails on drift',
        () async {
      final input = _contractsErrorCodesInput().path;
      final checkedIn = _checkedInErrorCodes().path;
      final tmp = Directory.systemTemp.createTempSync('tkwf_codegen_errcodes_');
      try {
        final pass = await _runCli(
          <String>[
            'error-codes',
            '--input',
            input,
            '--out',
            checkedIn,
            '--check',
          ],
        );
        expect(pass.exitCode, 0, reason: _cliOutput(pass));

        final outPath = '${tmp.path}${Platform.pathSeparator}nested'
            '${Platform.pathSeparator}server_error_codes.g.dart';
        final gen = await _runCli(
          <String>['error-codes', '--input', input, '--out', outPath],
        );
        expect(gen.exitCode, 0, reason: _cliOutput(gen));
        expect(
          File(outPath).readAsBytesSync(),
          _checkedInErrorCodes().readAsBytesSync(),
        );

        final checkGenerated = await _runCli(
          <String>[
            'error-codes',
            '--input',
            input,
            '--out',
            outPath,
            '--check'
          ],
        );
        expect(checkGenerated.exitCode, 0, reason: _cliOutput(checkGenerated));

        File(outPath).writeAsStringSync(
          '${File(outPath).readAsStringSync()}\n',
        );
        final drifted = await _runCli(
          <String>[
            'error-codes',
            '--input',
            input,
            '--out',
            outPath,
            '--check'
          ],
        );
        expect(drifted.exitCode, 1);
        expect(_cliOutput(drifted), contains('生成物漂移'));

        final missingOut = await _runCli(
          <String>[
            'error-codes',
            '--input',
            input,
            '--out',
            '${tmp.path}/missing.dart',
            '--check',
          ],
        );
        expect(missingOut.exitCode, 1);
        expect(_cliOutput(missingOut), contains('输出文件不存在'));

        final missingInput = await _runCli(
          <String>[
            'error-codes',
            '--input',
            '${tmp.path}/missing.json',
            '--out',
            outPath,
          ],
        );
        expect(missingInput.exitCode, 1);
        expect(_cliOutput(missingInput), contains('输入文件不存在'));

        final badInput = File('${tmp.path}${Platform.pathSeparator}bad.json');
        badInput.writeAsStringSync(
          jsonEncode(<String, Object?>{
            'codes': <Object?>[
              <String, Object?>{'name': 'Bad', 'code': 'not-upper'},
            ],
          }),
        );
        final bad = await _runCli(
          <String>['error-codes', '--input', badInput.path, '--out', outPath],
        );
        expect(bad.exitCode, 1);
        expect(_cliOutput(bad), contains('UPPER_SNAKE_CASE'));

        final bogus = await _runCli(
          <String>[
            'error-codes',
            '--input',
            input,
            '--out',
            outPath,
            '--bogus',
          ],
        );
        expect(bogus.exitCode, 1);
        expect(_cliOutput(bogus), contains('未知选项 --bogus'));

        final missingOutOpt = await _runCli(
          <String>['error-codes', '--input', input],
        );
        expect(missingOutOpt.exitCode, 1);
        expect(_cliOutput(missingOutOpt), contains('缺少必需选项 --out'));

        final noSubcommand = await _runCli(<String>[]);
        expect(noSubcommand.exitCode, 1);
        expect(_cliOutput(noSubcommand), contains('缺少子命令'));
      } finally {
        if (tmp.existsSync()) tmp.deleteSync(recursive: true);
      }
    }, timeout: const Timeout(Duration(minutes: 2)));
  });
}
