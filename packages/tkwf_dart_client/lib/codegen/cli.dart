/// CLI entry point for the TKWF Dart contract code generator.
///
/// File targets and options:
///   - `--ir contract.ir.json --out lib/contract [--check]`
///   - `error-codes --input error-codes.json --out server_error_codes.g.dart [--check]`
///
/// `--check` never writes; it compares the expected bytes against the existing
/// files and exits 1 on any missing/drifted/unexpected file.
library;

import 'dart:convert';
import 'dart:io';

import 'emit_dart.dart';
import 'emit_error_codes.dart';
import 'ir.dart';

const String _usage = '''
Usage:
  dart run tkwf_dart_client:codegen --ir <contract.ir.json> --out <dir> [--check]
  dart run tkwf_dart_client:codegen error-codes --input <error-codes.json> --out <file.dart> [--check]''';

Never _fail(String message) {
  stderr.writeln('[tkwf_dart_codegen] $message');
  exit(1);
}

Map<String, String> _parseOptions(
  List<String> args, {
  required Set<String> allowedFlags,
  required Set<String> allowedValueOptions,
  required Set<String> requiredOptions,
}) {
  final values = <String, String>{};
  final flags = <String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (arg.startsWith('--')) {
      final name = arg.substring(2);
      if (allowedFlags.contains(name)) {
        if (!flags.add(name)) {
          _fail('选项 --$name 重复指定。\n$_usage');
        }
        continue;
      }
      if (allowedValueOptions.contains(name)) {
        if (values.containsKey(name)) {
          _fail('选项 --$name 重复指定。\n$_usage');
        }
        if (i + 1 >= args.length) {
          _fail('选项 --$name 缺少取值。\n$_usage');
        }
        final value = args[++i];
        if (value.isEmpty || value.startsWith('--')) {
          _fail('选项 --$name 缺少有效取值。\n$_usage');
        }
        values[name] = value;
        continue;
      }
      _fail('未知选项 --$name。\n$_usage');
    } else {
      _fail('未知参数 "$arg"。\n$_usage');
    }
  }
  for (final required in requiredOptions) {
    if (!values.containsKey(required)) {
      _fail('缺少必需选项 --$required。\n$_usage');
    }
  }
  return {
    ...values,
    for (final flag in flags) flag: 'true',
  };
}

int _runContract(List<String> args) {
  final options = _parseOptions(
    args,
    allowedFlags: const {'check'},
    allowedValueOptions: const {'ir', 'out'},
    requiredOptions: const {'ir', 'out'},
  );
  final irPath = options['ir']!;
  final outDirPath = options['out']!;
  final check = options.containsKey('check');

  final irFile = File(irPath);
  if (!irFile.existsSync()) {
    _fail('IR 文件不存在：$irPath');
  }
  Object? decoded;
  try {
    decoded = jsonDecode(irFile.readAsStringSync());
  } on FormatException catch (err) {
    _fail('IR 文件不是合法 JSON（$irPath）：${err.message}');
  }
  final ContractIR ir;
  try {
    ir = parseContractIr(decoded);
  } on IrFormatError catch (err) {
    _fail(err.toString());
  }
  final Map<String, String> rendered;
  try {
    rendered = renderDartContract(ir);
  } on IrFormatError catch (err) {
    _fail(err.toString());
  }

  final outDir = Directory(outDirPath);
  if (check) {
    if (!outDir.existsSync()) {
      _fail('--check 失败：输出目录不存在：$outDirPath');
    }
    final problems = <String>[];
    for (final entry in rendered.entries) {
      final relativePath = entry.key.replaceAll('/', Platform.pathSeparator);
      final file = File('${outDir.path}${Platform.pathSeparator}$relativePath');
      if (!file.existsSync()) {
        problems.add('缺失 ${entry.key}');
        continue;
      }
      final expected = utf8.encode(entry.value);
      final actual = file.readAsBytesSync();
      if (!_bytesEqual(expected, actual)) {
        problems.add('漂移 ${entry.key}');
      }
    }
    final actualNames = _listGeneratedFiles(outDir);
    for (final name in actualNames.difference(rendered.keys.toSet())) {
      problems.add('多余文件 $name');
    }
    if (problems.isNotEmpty) {
      stderr.writeln(
        '[tkwf_dart_codegen] --check 失败（契约产物与 IR 不一致）：'
        '${problems.join('；')}',
      );
      exit(1);
    }
    stdout.writeln('tkwf_dart_codegen --check OK（${rendered.length} 个文件一致）');
    return 0;
  }

  outDir.createSync(recursive: true);
  for (final entry in rendered.entries) {
    final relativePath = entry.key.replaceAll('/', Platform.pathSeparator);
    final file = File('${outDir.path}${Platform.pathSeparator}$relativePath');
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(entry.value, flush: true);
  }
  final staleCandidates =
      _listGeneratedFiles(outDir).difference(rendered.keys.toSet());
  final stale = <String>[];
  final foreign = <String>[];
  for (final relative in staleCandidates) {
    final path = relative.replaceAll('/', Platform.pathSeparator);
    final file = File('${outDir.path}${Platform.pathSeparator}$path');
    if (!file.existsSync()) continue;
    if (_isOwnedCodegenArtifact(file)) {
      file.deleteSync();
      stale.add(relative);
    } else {
      foreign.add(relative);
    }
  }
  if (stale.isNotEmpty) {
    stdout.writeln(
      'tkwf_dart_codegen: 已清理过期生成物 ${stale.join('、')}',
    );
  }
  if (foreign.isNotEmpty) {
    stderr.writeln(
      '[tkwf_dart_codegen] 保留非本生成器生成的文件（未删除）：'
      '${foreign.join('、')}；请手工清理或确认 --out 未误指目录',
    );
    return 1;
  }
  stdout.writeln(
    'tkwf_dart_codegen: 已生成 ${rendered.length} 个契约文件到 ${outDir.path}',
  );
  return 0;
}

/// Whether [file] carries this generator's ownership marker in its prefix.
///
/// Stale cleanup may delete only artifacts emitted by `tkwf_dart_codegen`;
/// unrelated `*.g.dart` files under a mis-pointed `--out` must never be removed.
bool _isOwnedCodegenArtifact(File file) {
  RandomAccessFile? handle;
  try {
    handle = file.openSync();
    final head = utf8.decode(handle.readSync(512), allowMalformed: true);
    return head.contains('generator=tkwf_dart_codegen') ||
        head.contains('"generator": "tkwf_dart_codegen');
  } catch (_) {
    return false;
  } finally {
    handle?.closeSync();
  }
}

/// Recursively lists generated artifacts (`*.g.dart` / `contract-manifest.json`)
/// under [dir] as forward-slash relative paths.
Set<String> _listGeneratedFiles(Directory dir) {
  final out = <String>{};
  void walk(Directory current, String prefix) {
    for (final entity in current.listSync(followLinks: false)) {
      final name = entity.path.split(Platform.pathSeparator).last;
      final relative = prefix.isEmpty ? name : '$prefix/$name';
      if (entity is Directory) {
        walk(entity, relative);
      } else if (entity is File) {
        if (name.endsWith('.g.dart') || name == 'contract-manifest.json') {
          out.add(relative);
        }
      }
    }
  }

  walk(dir, '');
  return out;
}

int _runErrorCodes(List<String> args) {
  final options = _parseOptions(
    args,
    allowedFlags: const {'check'},
    allowedValueOptions: const {'input', 'out'},
    requiredOptions: const {'input', 'out'},
  );
  final inputPath = options['input']!;
  final outPath = options['out']!;
  final check = options.containsKey('check');

  final inputFile = File(inputPath);
  if (!inputFile.existsSync()) {
    _fail('error-codes 输入文件不存在：$inputPath');
  }
  final String rendered;
  try {
    rendered = renderServerErrorCodes(inputFile.readAsStringSync());
  } on ErrorCodesFormatError catch (err) {
    _fail(err.toString());
  }

  final outFile = File(outPath);
  if (check) {
    if (!outFile.existsSync()) {
      _fail('--check 失败：输出文件不存在：$outPath');
    }
    final expected = utf8.encode(rendered);
    final actual = outFile.readAsBytesSync();
    if (!_bytesEqual(expected, actual)) {
      _fail('--check 失败（错误码生成物漂移）：$outPath');
    }
    stdout.writeln('tkwf_dart_codegen error-codes --check OK');
    return 0;
  }
  outFile.parent.createSync(recursive: true);
  outFile.writeAsStringSync(rendered, flush: true);
  stdout.writeln('tkwf_dart_codegen: 已生成 $outPath');
  return 0;
}

bool _bytesEqual(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

void main(List<String> args) {
  if (args.isEmpty) {
    _fail('缺少子命令。\n$_usage');
  }
  if (args.first == '-h' || args.first == '--help') {
    stdout.writeln(_usage);
    exit(0);
  }
  if (args.first == 'error-codes') {
    exit(_runErrorCodes(args.sublist(1)));
  }
  exit(_runContract(args));
}
