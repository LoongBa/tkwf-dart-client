/// Error-codes emitter: `contracts/error-codes.json` →
/// `lib/src/generated/server_error_codes.g.dart`.
///
/// Single source of truth is the framework error-code metadata exported to
/// `error-codes.json`; the runtime `TkwfErrorCodes` references the generated
/// `TkwfServerErrorCodes` constants instead of hand-copied literals.
library;

import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;

import 'naming.dart';

const String codegenGenerator = 'tkwf_dart_codegen';
const String codegenVersion = '0.1.0';

/// Computes lowercase hex SHA-256 over UTF-8 bytes.
String sha256Hex(String text) =>
    crypto.sha256.convert(utf8.encode(text)).toString();

class ErrorCodesFormatError implements Exception {
  ErrorCodesFormatError(this.message);

  final String message;

  @override
  String toString() => '[tkwf_dart_codegen] $message';
}

Never _fail(String message) => throw ErrorCodesFormatError(message);

String _requireString(Object? value, String context) {
  if (value is! String || value.trim().isEmpty) {
    _fail('$context: 必须为非空字符串（实际 ${value.runtimeType}）');
  }
  return value;
}

/// Members that cannot be emitted as static constants of error-code classes
/// (`TkwfServerErrorCodes` / `TkwfContractErrorCodes`): fixed generated members
/// plus Dart `Object` instance members (`hashCode`/`runtimeType`/`toString`/
/// `noSuchMethod`), which would make generated classes fail `dart analyze`.
const Set<String> errorCodeClassMemberReserved = {
  'all',
  'serverCodeMap',
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
};

/// Normalizes CRLF / CR to LF so codegen output and its source hash are
/// byte-identical on Windows, Linux and macOS regardless of checkout EOL.
String normalizeCodegenLineEndings(String text) =>
    text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');

/// Renders `server_error_codes.g.dart` from the raw `error-codes.json` text.
String renderServerErrorCodes(String sourceText) {
  final normalizedSource = normalizeCodegenLineEndings(sourceText);
  Object? decoded;
  try {
    decoded = jsonDecode(normalizedSource);
  } on FormatException catch (err) {
    _fail('error-codes.json 不是合法 JSON：${err.message}');
  }
  if (decoded is! Map) {
    _fail('error-codes.json 根节点必须为对象');
  }
  final root = Map<String, Object?>.from(decoded);
  final schemaVersion = root['schemaVersion'];
  if (schemaVersion != null && (schemaVersion is! int || schemaVersion < 1)) {
    _fail('error-codes.json schemaVersion 非法：$schemaVersion');
  }
  final rawCodes = root['codes'];
  if (rawCodes is! List || rawCodes.isEmpty) {
    _fail('error-codes.json codes 为空，无法生成 Dart 常量（fail-loud）');
  }

  final seenNames = <String>{};
  final seenCodes = <String>{};
  final seenConstants = <String>{};
  final entries = <_ErrorCodeEntry>[];

  for (var i = 0; i < rawCodes.length; i++) {
    final ctx = 'error-codes.codes[$i]';
    final raw = rawCodes[i];
    if (raw is! Map) _fail('$ctx 必须为对象');
    final map = Map<String, Object?>.from(raw);
    final name = _requireString(map['name'], '$ctx.name');
    final code = _requireString(map['code'], '$ctx.code');
    if (!RegExp(r'^[A-Za-z_][A-Za-z0-9_]*$').hasMatch(name)) {
      _fail("error-codes name '$name' 不是合法标识符（fail-loud）");
    }
    if (!RegExp(r'^[A-Z][A-Z0-9_]*$').hasMatch(code)) {
      _fail("error-codes code '$code' 格式非法（须为 UPPER_SNAKE_CASE，fail-loud）");
    }
    if (!seenNames.add(name)) {
      _fail("error-codes 重复 name '$name'（fail-loud）");
    }
    if (!seenCodes.add(code)) {
      _fail("error-codes 重复 code '$code'（fail-loud）");
    }
    final clientOnlyRaw = map['clientOnly'];
    if (clientOnlyRaw != null && clientOnlyRaw is! bool) {
      _fail('$ctx.clientOnly 必须为 bool（实际 ${clientOnlyRaw.runtimeType}）');
    }
    final clientOnly = clientOnlyRaw == true;
    final constantName = escapeIdentifier(
      lowerFirst(name),
      {
        ...dartReservedWords,
        ...dartCoreTypeNames,
        ...errorCodeClassMemberReserved
      },
    );
    final camelBase = lowerFirst(name);
    // Renaming caused by a reserved word is a hard contract error: error-code
    // names must map to the documented lowerCamel constant without guessing.
    if (constantName != camelBase) {
      _fail(
        "error-codes name '$name' 的常量名 '$camelBase' 为 Dart 保留/冲突名（fail-loud）",
      );
    }
    if (!seenConstants.add(constantName)) {
      _fail("error-codes 常量名 '$constantName' 重复（name 需唯一小驼峰映射）");
    }
    entries.add(_ErrorCodeEntry(
      constantName: constantName,
      code: code,
      clientOnly: clientOnly,
    ));
  }

  final sourceHash = 'sha256:${sha256Hex(normalizedSource)}';
  final lines = <String>[
    '// GENERATED — DO NOT EDIT. sourceHash=$sourceHash '
        'generator=$codegenGenerator v$codegenVersion '
        'codeCount=${entries.length}',
    '',
    '/// Server error codes generated from `contracts/error-codes.json`.',
    '///',
    '/// Do not edit by hand; regenerate with:',
    '/// `dart run tkwf_dart_client:codegen error-codes '
        '--input contracts/error-codes.json --out lib/src/generated/server_error_codes.g.dart`.',
    'class TkwfServerErrorCodes {',
    '  TkwfServerErrorCodes._();',
    '',
  ];
  for (final entry in entries) {
    lines.add(
      '  static const String ${entry.constantName} = '
      '${dartStringLiteral(entry.code)};',
    );
  }
  lines.add('');
  lines.add(
      '  /// All declared codes in declaration order (includes clientOnly).');
  lines.add('  static const List<String> all = <String>[');
  for (final entry in entries) {
    lines.add('    ${dartStringLiteral(entry.code)},');
  }
  lines.add('  ];');
  lines.add('');
  lines.add(
      '  /// Wire code → canonical code map (clientOnly entries excluded).');
  lines.add(
      '  static const Map<String, String> serverCodeMap = <String, String>{');
  for (final entry in entries) {
    if (entry.clientOnly) continue;
    final literal = dartStringLiteral(entry.code);
    lines.add('    $literal: $literal,');
  }
  lines.add('  };');
  lines.add('}');
  return '${lines.join('\n')}\n';
}

class _ErrorCodeEntry {
  const _ErrorCodeEntry({
    required this.constantName,
    required this.code,
    required this.clientOnly,
  });

  final String constantName;
  final String code;
  final bool clientOnly;
}
