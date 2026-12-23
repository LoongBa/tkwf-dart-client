/// Dart contract emitter: `contract.ir.json` → `lib/contract/*.g.dart`.
///
/// Consumes the shared IR only (never parses SDL, never derives grouping,
/// selection or default fields). All output is deterministic: files are
/// sorted by schema name, line endings are `\n`, no timestamps are emitted.
library;

import 'dart:collection';
import 'dart:convert';

import '../src/error.dart';
import 'emit_error_codes.dart'
    show codegenGenerator, codegenVersion, errorCodeClassMemberReserved;
import 'ir.dart';
import 'naming.dart';

const Set<String> _skipTypes = {'Mutation', 'Query', 'Subscription'};
const Set<String> _skipMethods = {'toDto', 'toEntity', 'applyToEntity'};

/// Generated files live in the consumer's `lib/contract/`; they must import
/// the SDK through its published library (package URI), never via `../src/`.
const String _runtimeImport =
    "import 'package:tkwf_dart_client/tkwf_dart_client.dart';";

final RegExp _identifierPattern = RegExp(r'^[A-Za-z_][A-Za-z0-9_]*$');
final RegExp _decodeEncodePattern =
    RegExp(r'\btkwf(?:Decode|Encode)[A-Za-z]*\b');

int _compareText(String a, String b) => a.compareTo(b);

String _wrapNullable(String type, bool nonNull) {
  if (nonNull) return type;
  if (type.endsWith('?')) return type;
  return '$type?';
}

void _validateGraphqlName(String name, String context) {
  if (!_identifierPattern.hasMatch(name)) {
    throw IrFormatError('$context 名称 "$name" 非法（须为 GraphQL 标识符）');
  }
  // Leading underscores would generate library-private Dart members
  // (`_foo`), unreadable across generated files/consumer libraries.
  if (name.startsWith('_')) {
    throw IrFormatError(
      '$context 名称 "$name" 不能以下划线开头（生成后为私有符号，跨文件不可见；fail-loud）',
    );
  }
}

Set<String> _identifiersOf(String source) {
  final out = <String>{};
  for (final match in RegExp(r'[A-Za-z_][A-Za-z0-9_]*').allMatches(source)) {
    out.add(match.group(0)!);
  }
  return out;
}

class _EnumMember {
  const _EnumMember(this.wire, this.member);

  final String wire;
  final String member;
}

class _ModelField {
  _ModelField({
    required this.wireName,
    required this.dartName,
    required this.field,
  });

  final String wireName;
  final String dartName;
  final IrField field;
}

class _QeField {
  _QeField({
    required this.wireName,
    required this.dartName,
    required this.family,
    required this.enumDartType,
  });

  final String wireName;
  final String dartName;
  final String family;
  final String? enumDartType;
}

const Set<String> _scalarWireKinds = {
  'string',
  'number',
  'bigint',
  'boolean',
  'decimal',
  'date-time',
  'date',
  'any',
};

Map<String, String> _resolveScalarWires(ContractIR ir) {
  final raw = ir.scalarWires;
  if (raw == null) return kDefaultScalarWires;
  if (raw.keys.toSet().length != kDefaultScalarWires.length ||
      raw.keys.any((k) => !kDefaultScalarWires.containsKey(k))) {
    throw IrFormatError('IR scalarWires 必须为固定全量映射（fail-loud）');
  }
  for (final entry in raw.entries) {
    if (!_scalarWireKinds.contains(entry.value)) {
      throw IrFormatError('IR scalarWires.${entry.key} 非法：${entry.value}');
    }
  }
  return raw;
}

String? _expectedOperatorFamily(
  String gqlType,
  Set<String> enumNames,
  Map<String, String> scalarWires,
) {
  if (enumNames.contains(gqlType)) return 'enum';
  final wire = scalarWires[gqlType];
  switch (wire) {
    case 'string':
      return 'string';
    case 'number':
    case 'bigint':
      return 'number';
    case 'decimal':
      return 'decimal';
    case 'date-time':
    case 'date':
      return 'date';
    case 'boolean':
      return 'boolean';
    default:
      return null;
  }
}

class _EmitPlan {
  _EmitPlan(this.ir) {
    for (final type in ir.types) {
      _typeNames.add(type.name);
      _typesByName[type.name] = type;
    }
    for (final e in ir.enums) {
      _enumNames.add(e.name);
      _enumsByName[e.name] = e;
    }

    // Validate schema names before escaping (never silently mangle a contract).
    for (final type in ir.types) {
      _validateGraphqlName(type.name, 'IR 类型');
      for (final f in type.fields) {
        _validateGraphqlName(f.name, 'IR 类型 "${type.name}" 字段');
      }
    }
    for (final e in ir.enums) {
      _validateGraphqlName(e.name, 'IR 枚举');
    }
    for (final op in ir.operations) {
      _validateGraphqlName(op.field, 'IR 操作');
      _validateGraphqlName(op.service, 'IR 操作 "${op.field}" 服务');
      for (final arg in op.args) {
        _validateGraphqlName(arg.name, 'IR 操作 "${op.field}" 参数');
      }
    }
    for (final entity in ir.queryableEntities) {
      _validateGraphqlName(entity.name, 'IR 可查询实体');
      _validateGraphqlName(
          entity.resolverField, 'IR 可查询实体 "${entity.name}" resolver');
      for (final f in entity.fields) {
        _validateGraphqlName(f.name, 'IR 可查询实体 "${entity.name}" 字段');
      }
      for (final df in entity.defaultFields) {
        _validateGraphqlName(df, 'IR 可查询实体 "${entity.name}" defaultFields');
      }
    }

    final schemaNames = <String>[
      ..._typeNames,
      ..._enumNames,
    ]..sort(_compareText);
    _typeNaming = TypeNaming(schemaNames);

    // v4.10.180 (ADR162): per-field operatorFamily must agree with scalarWires
    // (legacy IR without scalarWires uses the same default table as ts-client).
    final scalarWires = _resolveScalarWires(ir);
    for (final entity in ir.queryableEntities) {
      for (final f in entity.fields) {
        final gqlName = namedType(f.gqlType);
        final expected =
            _expectedOperatorFamily(gqlName, _enumNames, scalarWires);
        if (expected == null) {
          throw IrFormatError(
            'IR 可查询实体 "${entity.name}" 字段 "${f.name}" 类型 "$gqlName" '
            '在 scalarWires 中无操作符族（fail-loud）',
          );
        }
        if (f.operatorFamily != expected) {
          throw IrFormatError(
            'IR 可查询实体 "${entity.name}" 字段 "${f.name}" '
            'operatorFamily "${f.operatorFamily}" 与 scalarWires 不一致'
            '（期望 "$expected"，gqlType=$gqlName；fail-loud）',
          );
        }
      }
    }

    for (final e in ir.enums) {
      final dartName = _typeNaming.dartName(e.name);
      final used = <String>{dartName};
      final members = <_EnumMember>[];
      for (final value in e.values) {
        final member = escapeEnumMember(enumValueToCamel(value), used);
        used.add(member);
        members.add(_EnumMember(value, member));
      }
      _enumMembers[e.name] = List.unmodifiable(members);
    }

    _claimedNames.addAll(_typeNaming.allDartNames);
    for (final name in _claimedNames) {
      if (name.startsWith('_')) {
        throw IrFormatError('生成的 Dart 类型名 "$name" 不能以下划线开头（跨文件不可见）');
      }
    }

    // Operations: sorted constants.
    final sortedOps = ir.operations.toList()
      ..sort((a, b) => _compareText(a.field, b.field));
    _sortedOperations = List.unmodifiable(sortedOps);
    final usedConstants = <String>{};
    for (final op in sortedOps) {
      final constant = escapeOperationConstant(op.field, usedConstants);
      usedConstants.add(constant);
      _opConstants[op.field] = constant;
    }
    _claimTopLevel('TkwfOperations', '操作元数据类');

    // Services: grouped by authoritative IR `service`, sorted by class name.
    for (final op in sortedOps) {
      _services.putIfAbsent(op.service, () => <IrOperation>[]).add(op);
    }
    final serviceNames = _services.keys.toList()..sort(_compareText);
    _sortedServiceNames = List.unmodifiable(serviceNames);
    for (final service in serviceNames) {
      final base = upperFirst(service);
      final className = '${escapeIdentifier(
        base,
        {...dartReservedWords, ...dartCoreTypeNames},
      )}Service';
      _serviceClassNames[service] = className;
      _claimTopLevel(className, '服务 "$service"');
      final usedMethods = <String>{};
      for (final op in _services[service]!) {
        var method = escapeServiceMethod(lowerFirst(op.field));
        while (usedMethods.contains(method)) {
          method = '${method}_';
        }
        usedMethods.add(method);
        _methodNames['$service\u0000${op.field}'] = method;
      }
    }

    // Argument Dart names (escaped + unique per operation, reserved options).
    for (final op in sortedOps) {
      final usedArgs = <String>{'options'};
      final names = <String>[];
      for (final arg in op.args) {
        var name = escapeArgument(arg.name);
        while (usedArgs.contains(name)) {
          name = '${name}_';
        }
        usedArgs.add(name);
        names.add(name);
      }
      _argNames[op.field] = List.unmodifiable(names);
    }

    // Model fields (methods skipped; deterministic schema field order).
    for (final type in ir.types) {
      if (_skipTypes.contains(type.name)) continue;
      final dartName = _typeNaming.dartName(type.name);
      final used = <String>{};
      final fields = <_ModelField>[];
      for (final f in type.fields) {
        if (_skipMethods.contains(f.name)) continue;
        var dartField = escapeModelField(f.name, dartName);
        while (used.contains(dartField)) {
          dartField = '${dartField}_';
        }
        used.add(dartField);
        fields.add(_ModelField(
          wireName: f.name,
          dartName: dartField,
          field: f,
        ));
      }
      _modelFields[type.name] = List.unmodifiable(fields);
    }
    _sortedModelTypes = ir.types
        .where((t) => !_skipTypes.contains(t.name))
        .toList()
      ..sort((a, b) => _compareText(a.name, b.name));

    // Queryable entities + typed helper classes.
    final sortedEntities = ir.queryableEntities.toList()
      ..sort((a, b) => _compareText(a.name, b.name));
    _sortedEntities = List.unmodifiable(sortedEntities);
    for (final entity in sortedEntities) {
      final type = _typesByName[entity.name];
      if (type == null || _skipTypes.contains(entity.name)) {
        throw IrFormatError('IR 可查询实体 "${entity.name}" 不在可生成类型中（fail-loud）');
      }
      final entityDart = _typeNaming.dartName(entity.name);
      final fieldsClass = '${entityDart}Fields';
      final selectClass = '${entityDart}SelectFields';
      final builderClass = '${entityDart}QueryBuilder';
      final extensionName = '${entityDart}QueryBuilderApi';
      _claimTopLevel(fieldsClass, '可查询实体 "${entity.name}" 字段类');
      _claimTopLevel(selectClass, '可查询实体 "${entity.name}" 选择类');
      _claimTopLevel(builderClass, '可查询实体 "${entity.name}" 构建器类');
      _claimTopLevel(extensionName, '可查询实体 "${entity.name}" 扩展');

      final modelWireNames =
          _modelFields[entity.name]!.map((f) => f.wireName).toSet();
      final entityFieldNames = entity.fields.map((f) => f.name).toSet();
      for (final df in entity.defaultFields) {
        if (!entityFieldNames.contains(df)) {
          throw IrFormatError(
            'IR 可查询实体 "${entity.name}" defaultFields 含未声明字段 "$df"（fail-loud）',
          );
        }
        if (!modelWireNames.contains(df)) {
          throw IrFormatError(
            'IR 可查询实体 "${entity.name}" defaultFields 字段 "$df" 不在类型定义中（fail-loud）',
          );
        }
      }
      final usedQeNames = <String>{};
      final qeFields = <_QeField>[];
      for (final f in entity.fields) {
        if (!modelWireNames.contains(f.name)) {
          throw IrFormatError(
            'IR 可查询实体 "${entity.name}" 字段 "${f.name}" 不在类型定义中（fail-loud）',
          );
        }
        var dartField = escapeQueryMember(f.name, usedQeNames);
        while (usedQeNames.contains(dartField)) {
          dartField = '${dartField}_';
        }
        usedQeNames.add(dartField);
        String? enumDartType;
        if (f.operatorFamily == 'enum') {
          final enumName = namedType(f.gqlType);
          if (!_enumNames.contains(enumName)) {
            throw IrFormatError(
              'IR 可查询实体 "${entity.name}" 字段 "${f.name}" 为 enum 家族，'
              '但类型 "$enumName" 不是已知枚举（fail-loud）',
            );
          }
          enumDartType = _typeNaming.dartName(enumName);
        }
        qeFields.add(_QeField(
          wireName: f.name,
          dartName: dartField,
          family: f.operatorFamily,
          enumDartType: enumDartType,
        ));
      }
      _qeFields[entity.name] = List.unmodifiable(qeFields);
    }
  }

  final ContractIR ir;
  final Set<String> _typeNames = {};
  final Set<String> _enumNames = {};
  final Map<String, IrType> _typesByName = {};
  final Map<String, IrEnum> _enumsByName = {};
  final Map<String, List<_EnumMember>> _enumMembers = {};
  late final TypeNaming _typeNaming;
  final Set<String> _claimedNames = {};
  final Map<String, String> _opConstants = {};
  late final List<IrOperation> _sortedOperations;
  final Map<String, List<IrOperation>> _services = {};
  late final List<String> _sortedServiceNames;
  final Map<String, String> _serviceClassNames = {};
  final Map<String, String> _methodNames = {};
  final Map<String, List<String>> _argNames = {};
  final Map<String, List<_ModelField>> _modelFields = {};
  late final List<IrType> _sortedModelTypes;
  late final List<IrQueryableEntity> _sortedEntities;
  final Map<String, List<_QeField>> _qeFields = {};

  /// Infrastructure names that this emitter claims itself (schema types could
  /// never use them: [TypeNaming] renames schema collisions first).
  static const Set<String> _ownInfraNames = {'TkwfOperations'};

  void _claimTopLevel(String name, String context) {
    if (name.startsWith('_')) {
      throw IrFormatError('$context 生成的 Dart 名称 "$name" 不能以下划线开头');
    }
    if (reservedGeneratedTypeNames.contains(name) &&
        !_ownInfraNames.contains(name)) {
      throw IrFormatError('$context 生成的 Dart 名称 "$name" 与 Dart/SDK 保留名冲突');
    }
    if (!_claimedNames.add(name)) {
      throw IrFormatError('$context 生成的 Dart 名称 "$name" 与其他生成类型冲突（fail-loud）');
    }
  }

  bool _isEnumName(String name) => _enumNames.contains(name);

  bool _isModelName(String name) =>
      _typeNames.contains(name) && !_skipTypes.contains(name);

  String _baseDartType(String gqlType, String context) {
    final name = namedType(gqlType);
    if (name.isEmpty) {
      throw IrFormatError('$context: 缺少类型名');
    }
    switch (name) {
      case 'String':
      case 'ID':
      case 'UUID':
      case 'Url':
      case 'URL':
      case 'LocalDate':
      case 'Decimal':
        return 'String';
      case 'Int':
      case 'Byte':
      case 'Short':
      case 'UnsignedByte':
      case 'Long':
        return 'int';
      case 'Float':
        return 'double';
      case 'DateTime':
        return 'DateTime';
      case 'Boolean':
        return 'bool';
      case 'Any':
      case 'JSON':
        return 'Object?';
    }
    if (_isEnumName(name)) return _typeNaming.dartName(name);
    if (_typeNames.contains(name)) {
      if (_skipTypes.contains(name)) {
        throw IrFormatError('$context 引用未生成的根类型 "$name"（fail-loud）');
      }
      return _typeNaming.dartName(name);
    }
    // Unknown scalar/complex GraphQL type: preserve raw JSON structure.
    return 'Object?';
  }

  String typeExpr({
    required String gqlType,
    required bool isList,
    required bool isNonNull,
    bool? listElemNonNull,
    bool defaultListElemNonNull = false,
    required String context,
  }) {
    final base = _baseDartType(gqlType, context);
    String core;
    if (isList) {
      final elemNN = listElemNonNull ?? defaultListElemNonNull;
      core = 'List<${_wrapNullable(base, elemNN)}>';
    } else {
      core = base;
    }
    return _wrapNullable(core, isNonNull);
  }

  String decodeExpr({
    required String valueExpr,
    required String pathExpr,
    required String gqlType,
    required bool isList,
    required bool isNonNull,
    bool? listElemNonNull,
    bool defaultListElemNonNull = false,
    required String context,
  }) {
    final base = _baseDartType(gqlType, context);
    if (!isList && base == 'Object?') return valueExpr;
    final name = namedType(gqlType);

    String decodeNonNull({required String expr, required String path}) {
      final scalar = _scalarDecoder(name, base, expr, path);
      if (scalar != null) return scalar;
      if (_isEnumName(name)) {
        return '$base.fromWire(tkwfDecodeString($expr, $path))';
      }
      if (_isModelName(name)) {
        return '$base.fromJson(tkwfDecodeMap($expr, $path))';
      }
      return expr;
    }

    String expression;
    if (isList) {
      final elemNN = listElemNonNull ?? defaultListElemNonNull;
      final elemType = _wrapNullable(base, elemNN);
      String elemExpr;
      if (base == 'Object?') {
        elemExpr = 'item';
      } else {
        final decoded = decodeNonNull(expr: 'item', path: 'itemPath');
        elemExpr = elemNN ? decoded : 'item == null ? null : $decoded';
      }
      expression = 'tkwfDecodeListOf<$elemType>('
          '$valueExpr, $pathExpr, (item, itemPath) => $elemExpr)';
    } else {
      expression = decodeNonNull(expr: valueExpr, path: pathExpr);
    }
    if (isNonNull) return expression;
    return '$valueExpr == null ? null : $expression';
  }

  String? _scalarDecoder(
    String name,
    String base,
    String expr,
    String path,
  ) {
    switch (name) {
      case 'String':
      case 'ID':
      case 'UUID':
      case 'Url':
      case 'URL':
      case 'LocalDate':
        return 'tkwfDecodeString($expr, $path)';
      case 'Int':
      case 'Byte':
      case 'Short':
      case 'UnsignedByte':
      case 'Long':
        return 'tkwfDecodeInt($expr, $path)';
      case 'Float':
        return 'tkwfDecodeDouble($expr, $path)';
      case 'Decimal':
        return 'tkwfDecodeDecimal($expr, $path)';
      case 'DateTime':
        return 'tkwfDecodeDateTime($expr, $path)';
      case 'Boolean':
        return 'tkwfDecodeBool($expr, $path)';
      case 'Any':
      case 'JSON':
        return expr;
    }
    return null;
  }

  /// Whether encoding the field needs a non-null receiver (method call).
  bool encodeNeedsNonNull({
    required String gqlType,
    required bool isList,
  }) {
    final name = namedType(gqlType);
    if (name == 'DateTime' || _isEnumName(name) || _isModelName(name)) {
      return true;
    }
    return false;
  }

  String encodeExpr({
    required String valueExpr,
    required String gqlType,
    required bool isList,
    bool? listElemNonNull,
    required String context,
  }) {
    final name = namedType(gqlType);
    final isDateTime = name == 'DateTime';
    final isEnum = _isEnumName(name);
    final isModel = _isModelName(name);
    if (!isDateTime && !isEnum && !isModel) return valueExpr;
    if (!isList) {
      if (isDateTime) return 'tkwfEncodeDateTime($valueExpr)';
      return '$valueExpr.toJson()';
    }
    final elemNN = listElemNonNull ?? false;
    String itemExpr;
    if (isDateTime) {
      itemExpr = elemNN
          ? 'tkwfEncodeDateTime(e)'
          : 'e == null ? null : tkwfEncodeDateTime(e)';
    } else {
      itemExpr = elemNN ? 'e.toJson()' : 'e?.toJson()';
    }
    return '$valueExpr.map((e) => $itemExpr).toList()';
  }

  String modelFieldType(IrField field, String context) => typeExpr(
        gqlType: field.gqlType,
        isList: field.isList,
        isNonNull: field.isNonNull,
        listElemNonNull: field.listElemNonNull,
        context: context,
      );

  String opReturnType(IrOperation op) => typeExpr(
        gqlType: op.returnType,
        isList: op.returnIsList,
        isNonNull: op.returnIsNonNull,
        listElemNonNull:
            op.returnIsList ? (op.returnListElemNonNull ?? false) : null,
        defaultListElemNonNull: false,
        context: "操作 '${op.field}' 返回类型",
      );

  String opDecodeExpr(IrOperation op) => decodeExpr(
        valueExpr: 'data',
        pathExpr: dartStringLiteral(op.field),
        gqlType: op.returnType,
        isList: op.returnIsList,
        isNonNull: op.returnIsNonNull,
        listElemNonNull:
            op.returnIsList ? (op.returnListElemNonNull ?? false) : null,
        defaultListElemNonNull: false,
        context: "操作 '${op.field}' 返回类型",
      );
}

String _header(ContractIR ir) =>
    '// GENERATED — DO NOT EDIT. schemaHash=${ir.schemaHash} '
    'contractHash=${ir.contractHash} generator=$codegenGenerator '
    'v$codegenVersion';

String _renderEnums(_EmitPlan plan) {
  final ir = plan.ir;
  final header = _header(ir);
  final enums = ir.enums.toList()..sort((a, b) => _compareText(a.name, b.name));
  if (enums.isEmpty) {
    return '$header\n\n// No enums in this contract.\n';
  }
  final lines = <String>[header, ''];
  for (var i = 0; i < enums.length; i++) {
    final e = enums[i];
    final dartName = plan._typeNaming.dartName(e.name);
    final enumMembers = plan._enumMembers[e.name]!;
    final members = [
      for (final m in enumMembers)
        '  ${m.member}(${dartStringLiteral(m.wire)})',
    ];
    lines.add('enum $dartName {');
    lines.addAll(members.map((m) => '$m,').toList()
      ..[members.length - 1] = '${members.last};');
    lines.add('');
    lines.add('  const $dartName(this.wireValue);');
    lines.add('');
    lines.add('  /// Original schema enum token (stable wire value).');
    lines.add('  final String wireValue;');
    lines.add('');
    lines.add('  static $dartName fromWire(String value) {');
    lines.add('    switch (value) {');
    for (final m in enumMembers) {
      lines.add('      case ${dartStringLiteral(m.wire)}:');
      lines.add('        return $dartName.${m.member};');
    }
    lines.add('      default:');
    lines.add(
      "        throw FormatException('Unknown $dartName wire value: "
      r"$value"
      "');",
    );
    lines.add('    }');
    lines.add('  }');
    lines.add('');
    lines.add('  String toJson() => wireValue;');
    lines.add('}');
    if (i != enums.length - 1) lines.add('');
  }
  lines.add('');
  return lines.join('\n');
}

String _renderModels(_EmitPlan plan) {
  final ir = plan.ir;
  final header = _header(ir);
  final types = plan._sortedModelTypes;
  if (types.isEmpty) {
    return '$header\n\n// No model types in this contract.\n';
  }
  final bodyLines = <String>[];
  for (var i = 0; i < types.length; i++) {
    final type = types[i];
    final className = plan._typeNaming.dartName(type.name);
    final fields = plan._modelFields[type.name]!;
    if (i > 0) bodyLines.add('');
    bodyLines.add('class $className {');
    if (fields.isEmpty) {
      bodyLines.add('  const $className();');
    } else {
      bodyLines.add('  const $className({');
      for (final f in fields) {
        final prefix = f.field.isNonNull ? 'required ' : '';
        bodyLines.add('    ${prefix}this.${f.dartName},');
      }
      bodyLines.add('  });');
      bodyLines.add('');
      for (final f in fields) {
        final typeText = plan.modelFieldType(
          f.field,
          '类型 "${type.name}" 字段 "${f.wireName}"',
        );
        bodyLines.add('  final $typeText ${f.dartName};');
      }
    }
    bodyLines.add('');
    bodyLines.add('  /// Dart field name → GraphQL wire field name.');
    bodyLines.add(
        '  static const Map<String, String> wireNames = <String, String>{');
    for (final f in fields) {
      bodyLines.add(
        '    ${dartStringLiteral(f.dartName)}: '
        '${dartStringLiteral(f.wireName)},',
      );
    }
    bodyLines.add('  };');
    bodyLines.add('');
    bodyLines.add('  factory $className.fromJson(Map<String, dynamic> json) {');
    if (fields.isEmpty) {
      bodyLines.add('    return const $className();');
    } else {
      bodyLines.add('    return $className(');
      for (final f in fields) {
        final decode = plan.decodeExpr(
          valueExpr: 'json[${dartStringLiteral(f.wireName)}]',
          pathExpr: dartStringLiteral('$className.${f.wireName}'),
          gqlType: f.field.gqlType,
          isList: f.field.isList,
          isNonNull: f.field.isNonNull,
          listElemNonNull: f.field.listElemNonNull,
          context: '类型 "${type.name}" 字段 "${f.wireName}"',
        );
        bodyLines.add('      ${f.dartName}: $decode,');
      }
      bodyLines.add('    );');
    }
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add('  Map<String, dynamic> toJson() {');
    bodyLines.add('    return <String, dynamic>{');
    for (final f in fields) {
      final wireLiteral = dartStringLiteral(f.wireName);
      final encodeContext = '类型 "${type.name}" 字段 "${f.wireName}"';
      if (f.field.isNonNull) {
        final encoded = plan.encodeExpr(
          valueExpr: f.dartName,
          gqlType: f.field.gqlType,
          isList: f.field.isList,
          listElemNonNull: f.field.listElemNonNull,
          context: encodeContext,
        );
        bodyLines.add('      $wireLiteral: $encoded,');
      } else {
        final needsBang = plan.encodeNeedsNonNull(
          gqlType: f.field.gqlType,
          isList: f.field.isList,
        );
        final valueExpr = needsBang ? '${f.dartName}!' : f.dartName;
        final encoded = plan.encodeExpr(
          valueExpr: valueExpr,
          gqlType: f.field.gqlType,
          isList: f.field.isList,
          listElemNonNull: f.field.listElemNonNull,
          context: encodeContext,
        );
        bodyLines.add(
          '      if (${f.dartName} != null) $wireLiteral: $encoded,',
        );
      }
    }
    bodyLines.add('    };');
    bodyLines.add('  }');
    bodyLines.add('}');
  }

  final body = bodyLines.join('\n');
  final imports = <String>[];
  if (_decodeEncodePattern.hasMatch(body)) {
    imports.add(_runtimeImport);
  }
  final identifiers = _identifiersOf(body);
  final usesEnum = ir.enums.any(
    (e) => identifiers.contains(plan._typeNaming.dartName(e.name)),
  );
  if (usesEnum) {
    imports.add("import 'enums.g.dart';");
  }
  final out = <String>[header, ''];
  if (imports.isNotEmpty) {
    out.addAll(imports);
    out.add('');
  }
  out.add(body);
  out.add('');
  return out.join('\n');
}

String _renderOperations(_EmitPlan plan) {
  final ir = plan.ir;
  final header = _header(ir);
  final ops = plan._sortedOperations;
  final lines = <String>[
    header,
    '// ignore_for_file: constant_identifier_names',
    '',
    _runtimeImport,
    '',
    '/// Compile-time operation metadata (field/kind/selection/variableTypes).',
    'class TkwfOperations {',
    '  TkwfOperations._();',
  ];
  for (final op in ops) {
    final constant = plan._opConstants[op.field]!;
    lines.add('');
    lines.add('  static const TkwfOperation $constant = TkwfOperation(');
    lines.add('    field: ${dartStringLiteral(op.field)},');
    lines.add('    kind: TkwfOperationKind.${op.kind},');
    final selection = op.selection?.trim();
    if (selection != null && selection.isNotEmpty) {
      lines.add('    selection: ${dartStringLiteral(selection)},');
    }
    if (op.args.isNotEmpty) {
      lines.add('    variableTypes: <String, String>{');
      for (final arg in op.args) {
        final variableType = op.variableTypes[arg.name] ?? arg.variableType;
        lines.add(
          '      ${dartStringLiteral(arg.name)}: '
          '${dartStringLiteral(variableType)},',
        );
      }
      lines.add('    },');
    }
    lines.add('  );');
  }
  lines.add('}');
  lines.add('');
  return lines.join('\n');
}

String _renderServices(_EmitPlan plan) {
  final ir = plan.ir;
  final header = _header(ir);
  final bodyLines = <String>[];
  for (var i = 0; i < plan._sortedServiceNames.length; i++) {
    final service = plan._sortedServiceNames[i];
    final className = plan._serviceClassNames[service]!;
    final ops = plan._services[service]!;
    if (i > 0) bodyLines.add('');
    bodyLines.add('class $className extends TkwfService {');
    bodyLines.add('  $className(super.context);');
    for (final op in ops) {
      bodyLines.add('');
      final method = plan._methodNames['$service\u0000${op.field}']!;
      final returnType = plan.opReturnType(op);
      final argNames = plan._argNames[op.field]!;
      if (op.args.isEmpty) {
        bodyLines.add(
          '  Future<$returnType> $method({TkwfCallOptions? options}) {',
        );
      } else {
        bodyLines.add('  Future<$returnType> $method({');
        for (var a = 0; a < op.args.length; a++) {
          final arg = op.args[a];
          final hasDefault = arg.defaultValue != null;
          final argType = plan.typeExpr(
            gqlType: arg.gqlType,
            isList: arg.isList,
            isNonNull: arg.isNonNull && !hasDefault,
            listElemNonNull: arg.listElemNonNull,
            context: "操作 '${op.field}' 参数 '${arg.name}'",
          );
          final prefix = (arg.isNonNull && !hasDefault) ? 'required ' : '';
          bodyLines.add('    $prefix$argType ${argNames[a]},');
        }
        bodyLines.add('    TkwfCallOptions? options,');
        bodyLines.add('  }) {');
      }
      bodyLines.add(
        '    return callOperation<$returnType>(',
      );
      bodyLines.add('      TkwfOperations.${plan._opConstants[op.field]},');
      if (op.args.isNotEmpty) {
        bodyLines.add('      variables: <String, dynamic>{');
        for (var a = 0; a < op.args.length; a++) {
          final arg = op.args[a];
          final dartArg = argNames[a];
          final wireLiteral = dartStringLiteral(arg.name);
          final encodeContext = "操作 '${op.field}' 参数 '${arg.name}'";
          if (arg.isNonNull && arg.defaultValue == null) {
            final encoded = plan.encodeExpr(
              valueExpr: dartArg,
              gqlType: arg.gqlType,
              isList: arg.isList,
              listElemNonNull: arg.listElemNonNull,
              context: encodeContext,
            );
            bodyLines.add('        $wireLiteral: $encoded,');
          } else {
            // Collection-if narrows the parameter to non-nullable here.
            final encoded = plan.encodeExpr(
              valueExpr: dartArg,
              gqlType: arg.gqlType,
              isList: arg.isList,
              listElemNonNull: arg.listElemNonNull,
              context: encodeContext,
            );
            bodyLines.add(
              '        if ($dartArg != null) $wireLiteral: $encoded,',
            );
          }
        }
        bodyLines.add('      },');
      }
      bodyLines.add('      decode: (data) => ${plan.opDecodeExpr(op)},');
      bodyLines.add('      options: options,');
      bodyLines.add('    );');
      bodyLines.add('  }');
    }
    bodyLines.add('}');
  }
  final body = bodyLines.join('\n');
  final identifiers = _identifiersOf(body);
  final imports = <String>[_runtimeImport];
  if (ir.enums.any(
    (e) => identifiers.contains(plan._typeNaming.dartName(e.name)),
  )) {
    imports.add("import 'enums.g.dart';");
  }
  if (plan._sortedModelTypes.any(
    (t) => identifiers.contains(plan._typeNaming.dartName(t.name)),
  )) {
    imports.add("import 'models.g.dart';");
  }
  imports.add("import 'operations.g.dart';");
  imports.sort(_compareText);

  final out = <String>[
    header,
    '// ignore_for_file: non_constant_identifier_names',
    '',
  ];
  out.addAll(imports);
  out.add('');
  out.add(body);
  out.add('');
  return out.join('\n');
}

String _operatorClassFor(_QeField field) {
  switch (field.family) {
    case 'string':
      return 'StringFieldOperators';
    case 'number':
      return 'NumberFieldOperators';
    case 'decimal':
      return 'DecimalFieldOperators';
    case 'date':
      return 'DateFieldOperators';
    case 'boolean':
      return 'BooleanFieldOperators';
    case 'enum':
      return 'EnumFieldOperators';
    default:
      throw IrFormatError('未知 operatorFamily：${field.family}');
  }
}

String _renderQueryBuilders(_EmitPlan plan) {
  final ir = plan.ir;
  final header = _header(ir);
  final entities = plan._sortedEntities;
  if (entities.isEmpty) {
    return '$header\n\n// No queryable entities in this contract.\n';
  }
  final bodyLines = <String>[];
  for (var i = 0; i < entities.length; i++) {
    final entity = entities[i];
    final entityDart = plan._typeNaming.dartName(entity.name);
    final fieldsClass = '${entityDart}Fields';
    final selectClass = '${entityDart}SelectFields';
    final builderClass = '${entityDart}QueryBuilder';
    final extName = '${entityDart}QueryBuilderApi';
    final qeFields = plan._qeFields[entity.name]!;
    if (i > 0) bodyLines.add('');

    // Fields operator class.
    bodyLines.add('class $fieldsClass {');
    for (final f in qeFields) {
      final wireLiteral = dartStringLiteral(f.wireName);
      if (f.family == 'enum') {
        final enumType = f.enumDartType!;
        bodyLines.add(
          '  EnumFieldOperators<$fieldsClass, $enumType> get ${f.dartName} =>',
        );
        bodyLines.add(
          '      EnumFieldOperators<$fieldsClass, $enumType>('
          '$wireLiteral, this, (e) => e.wireValue);',
        );
      } else {
        final opClass = _operatorClassFor(f);
        bodyLines.add(
          '  $opClass<$fieldsClass> get ${f.dartName} => '
          '$opClass<$fieldsClass>($wireLiteral, this);',
        );
      }
    }
    bodyLines.add('}');
    bodyLines.add('');

    // Select token class.
    bodyLines.add('class $selectClass {');
    for (final f in qeFields) {
      bodyLines.add(
        '  SelectFieldToken get ${f.dartName} => '
        'const SelectFieldToken(${dartStringLiteral(f.wireName)});',
      );
    }
    bodyLines.add('}');
    bodyLines.add('');

    // Builder subclass.
    final defaultFieldsLiteral =
        entity.defaultFields.map(dartStringLiteral).join(', ');
    bodyLines
        .add('class $builderClass extends QueryBuilderBase<$entityDart> {');
    bodyLines.add('  $builderClass(TkwfContext context)');
    bodyLines.add('      : super(');
    bodyLines.add('          context,');
    bodyLines.add(
      '          resolverField: ${dartStringLiteral(entity.resolverField)},',
    );
    bodyLines.add(
      '          defaultFields: const <String>[$defaultFieldsLiteral],',
    );
    bodyLines.add(
      '          decodeEntity: (json) => '
      '$entityDart.fromJson(tkwfDecodeMap(json, '
      '${dartStringLiteral(entityDart)})),',
    );
    bodyLines.add('        );');
    bodyLines.add('');
    bodyLines.add('  @override');
    bodyLines.add(
      '  QueryBuilderBase<$entityDart> newInstance() => $builderClass(context);',
    );
    bodyLines.add('}');
    bodyLines.add('');

    // Typed chain extension.
    bodyLines.add(
      'extension $extName on QueryBuilderBase<$entityDart> {',
    );
    bodyLines.add(
      '  QueryBuilderBase<$entityDart> where(',
    );
    bodyLines.add(
      '    PredicateNode<$fieldsClass> Function($fieldsClass f) predicate,',
    );
    bodyLines.add('  ) {');
    bodyLines.add(
      '    addPredicateFilter(predicate($fieldsClass()).toFilter());',
    );
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add('  QueryBuilderBase<$entityDart> whereGroup(');
    bodyLines.add(
      '    void Function(GroupBuilder<$fieldsClass> g) build,',
    );
    bodyLines.add('  ) {');
    bodyLines.add('    final fields = $fieldsClass();');
    bodyLines.add('    final group = GroupBuilder<$fieldsClass>();');
    bodyLines.add('    build(group);');
    bodyLines.add('    final filter = group.build(fields);');
    bodyLines.add('    if (filter.isNotEmpty) addPredicateFilter(filter);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add('  QueryBuilderBase<$entityDart> orderBy(');
    bodyLines.add(
      '    SortNode Function($fieldsClass f) selector,',
    );
    bodyLines.add('  ) {');
    bodyLines.add('    final node = selector($fieldsClass());');
    bodyLines.add('    setSort(node.field, desc: node.isDesc);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add('  QueryBuilderBase<$entityDart> thenBy(');
    bodyLines.add(
      '    SortNode Function($fieldsClass f) selector,',
    );
    bodyLines.add('  ) {');
    bodyLines.add('    final node = selector($fieldsClass());');
    bodyLines.add('    addSort(node.field, desc: node.isDesc);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add(
      '  QueryBuilderBase<$entityDart> orderByField('
      "String field, [String direction = 'ASC']) {",
    );
    bodyLines.add('    applyOrderByField(field, direction);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add(
      '  QueryBuilderBase<$entityDart> thenByField('
      "String field, [String direction = 'ASC']) {",
    );
    bodyLines.add('    applyThenByField(field, direction);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add('  QueryBuilderBase<$entityDart> select(');
    bodyLines.add(
      '    List<SelectFieldToken> Function($selectClass s) selector,',
    );
    bodyLines.add('  ) {');
    bodyLines.add('    final tokens = selector($selectClass());');
    bodyLines.add('    setSelectedFields(tokens.map((token) => token.name));');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add(
      '  QueryBuilderBase<$entityDart> page(int page, [int pageSize = 20]) {',
    );
    bodyLines.add('    applyPage(page, pageSize);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines
        .add('  QueryBuilderBase<$entityDart> nextPage([int? pageSize]) {');
    bodyLines.add('    advancePage(pageSize);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines
        .add('  QueryBuilderBase<$entityDart> prevPage([int? pageSize]) {');
    bodyLines.add('    retreatPage(pageSize);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add('  QueryBuilderBase<$entityDart> take(int count) {');
    bodyLines.add('    applyTake(count);');
    bodyLines.add('    return this;');
    bodyLines.add('  }');
    bodyLines.add('');
    bodyLines.add(
      '  QueryBuilderBase<$entityDart> clone() => cloneBuilder();',
    );
    bodyLines.add('');
    bodyLines.add(
      '  Future<TkwfPagedResponse<$entityDart>> toPage('
      '[TkwfCallOptions? options]) => executePage(options);',
    );
    bodyLines.add('');
    bodyLines.add(
      '  Future<List<$entityDart>> toList([TkwfCallOptions? options]) => '
      'executeList(options);',
    );
    bodyLines.add('');
    bodyLines.add(
      '  Future<int> count([TkwfCallOptions? options]) => '
      'executeCount(options);',
    );
    bodyLines.add('}');
  }

  final body = bodyLines.join('\n');
  final identifiers = _identifiersOf(body);
  final imports = <String>[_runtimeImport];
  if (ir.enums.any(
    (e) => identifiers.contains(plan._typeNaming.dartName(e.name)),
  )) {
    imports.add("import 'enums.g.dart';");
  }
  imports.add("import 'models.g.dart';");
  imports.sort(_compareText);

  final out = <String>[
    header,
    '// ignore_for_file: use_super_parameters',
    '',
  ];
  out.addAll(imports);
  out.add('');
  out.add(body);
  out.add('');
  return out.join('\n');
}

String _renderRegistry(_EmitPlan plan) {
  final ir = plan.ir;
  final header = _header(ir);
  final imports = <String>[_runtimeImport];
  if (plan._sortedEntities.isNotEmpty) {
    imports.add("import 'models.g.dart';");
    imports.add("import 'query_builders.g.dart';");
  }
  imports.add("import 'services.g.dart';");
  imports.sort(_compareText);

  final lines = <String>[
    header,
    '',
    ...imports,
    '',
    '/// Generated contract registry consumed by `TkwfHost.init(contracts: ...)`.',
    'final TkwfContracts tkwfContracts = TkwfContracts(',
    '  services: <Type, TkwfServiceFactory>{',
  ];
  for (final service in plan._sortedServiceNames) {
    final className = plan._serviceClassNames[service]!;
    lines.add('    $className: $className.new,');
  }
  lines.add('  },');
  if (plan._sortedEntities.isEmpty) {
    lines.add('  queryBuilders: <Type, TkwfQueryBuilderFactory>{},');
  } else {
    lines.add('  queryBuilders: <Type, TkwfQueryBuilderFactory>{');
    for (final entity in plan._sortedEntities) {
      final entityDart = plan._typeNaming.dartName(entity.name);
      lines.add('    $entityDart: ${entityDart}QueryBuilder.new,');
    }
    lines.add('  },');
  }
  final sortedExtraErrorCodes = ir.errorCodes
      .map((code) => code.code)
      .where((code) => !TkwfErrorCodes.all.contains(code))
      .toSet()
      .toList()
    ..sort(_compareText);
  if (sortedExtraErrorCodes.isEmpty) {
    lines.add('  clientErrorCodes: TkwfErrorCodes.all,');
  } else {
    lines.add('  clientErrorCodes: const <String>[');
    lines.add('    ...TkwfErrorCodes.all,');
    for (final code in sortedExtraErrorCodes) {
      lines.add('    ${dartStringLiteral(code)},');
    }
    lines.add('  ],');
  }
  lines.add(');');
  final consumerErrorCodes = _collectConsumerErrorCodes(plan);
  if (consumerErrorCodes.isNotEmpty) {
    lines.add('');
    lines.add(
      '/// Consumer-declared open business error codes (from config.errorCodes).',
    );
    lines.add('class TkwfContractErrorCodes {');
    lines.add('  TkwfContractErrorCodes._();');
    for (final entry in consumerErrorCodes) {
      lines.add(
        '  static const String ${entry.name} = ${dartStringLiteral(entry.code)};',
      );
    }
    lines.add('  static const List<String> all = <String>[');
    for (final entry in consumerErrorCodes) {
      lines.add('    ${entry.name},');
    }
    lines.add('  ];');
    lines.add('}');
  }
  lines.add('');
  return lines.join('\n');
}

final RegExp _consumerErrorCodePattern =
    RegExp(r'^[A-Z][A-Z0-9]*(?:_[A-Z0-9]+)*$');

class _ConsumerErrorCodeEntry {
  const _ConsumerErrorCodeEntry(this.name, this.code);
  final String name;
  final String code;
}

String _consumerLowerCamelName(String code) {
  final parts = code.split('_').map((part) => part.toLowerCase()).toList();
  if (parts.isEmpty) return '';
  final buffer = StringBuffer(parts.first);
  for (final part in parts.skip(1)) {
    buffer.write(part[0].toUpperCase() + part.substring(1));
  }
  return buffer.toString();
}

List<_ConsumerErrorCodeEntry> _collectConsumerErrorCodes(_EmitPlan plan) {
  final raw = plan.ir.errorCodes
      .where((entry) => entry.category == 'consumer')
      .toList();
  if (raw.isEmpty) return const [];
  final topLevel = <String>{
    ...plan._claimedNames,
    'TkwfContracts',
    'tkwfContracts',
    'TkwfOperations',
    'TkwfServerErrorCodes',
  };
  if (topLevel.contains('TkwfContractErrorCodes')) {
    throw IrFormatError(
      '生成顶层符号与开放错误码常量类名 TkwfContractErrorCodes 冲突（config.errorCodes）',
    );
  }
  raw.sort((a, b) => _compareText(a.code, b.code));
  final reserved = <String>{
    ...dartReservedWords,
    ...errorCodeClassMemberReserved,
  };
  final seenCodes = <String>{};
  final seenNames = <String, String>{};
  final out = <_ConsumerErrorCodeEntry>[];
  for (final entry in raw) {
    final code = entry.code;
    if (code.length > 128 || !_consumerErrorCodePattern.hasMatch(code)) {
      throw IrFormatError(
        'IR 开放错误码 "$code" 非法（须 SCREAMING_SNAKE_CASE 且长度 ≤128）',
      );
    }
    if (!seenCodes.add(code)) {
      throw IrFormatError('IR 开放错误码重复 "$code"');
    }
    final name = _consumerLowerCamelName(code);
    if (reserved.contains(name)) {
      throw IrFormatError(
        '开放错误码 "$code" 派生成员名 "$name" 命中保留字或固定成员（all/serverCodeMap/Object 内置成员）',
      );
    }
    final previous = seenNames[name];
    if (previous != null) {
      throw IrFormatError(
        '开放错误码 "$previous" 与 "$code" 派生成员名冲突（$name）',
      );
    }
    seenNames[name] = code;
    out.add(_ConsumerErrorCodeEntry(name, code));
  }
  return out;
}

String _renderBarrel(_EmitPlan plan) {
  final header = _header(plan.ir);
  return [
    header,
    '',
    "export 'enums.g.dart';",
    "export 'models.g.dart';",
    "export 'operations.g.dart';",
    "export 'query_builders.g.dart';",
    "export 'registry.g.dart';",
    "export 'services.g.dart';",
    '',
  ].join('\n');
}

String _renderManifest(_EmitPlan plan) {
  final ir = plan.ir;
  final operations = plan._sortedOperations.map((op) {
    final argNames = plan._argNames[op.field]!;
    final variableTypes = SplayTreeMap<String, String>();
    for (final arg in op.args) {
      variableTypes[arg.name] = op.variableTypes[arg.name] ?? arg.variableType;
    }
    return <String, Object?>{
      'field': op.field,
      'kind': op.kind,
      'service': op.service,
      'dartService': plan._serviceClassNames[op.service],
      'dartMethod': plan._methodNames['${op.service}\u0000${op.field}'],
      'returnType': op.returnType,
      'returnIsList': op.returnIsList,
      'returnIsNonNull': op.returnIsNonNull,
      if (op.returnListElemNonNull != null)
        'returnListElemNonNull': op.returnListElemNonNull,
      'hasSelection': (op.selection?.trim().isNotEmpty ?? false),
      'variableTypes': variableTypes,
      'args': [
        for (var i = 0; i < op.args.length; i++)
          <String, Object?>{
            'name': op.args[i].name,
            'dartName': argNames[i],
            'gqlType': op.args[i].gqlType,
            'isNonNull': op.args[i].isNonNull,
            'isList': op.args[i].isList,
            if (op.args[i].listElemNonNull != null)
              'listElemNonNull': op.args[i].listElemNonNull,
            'variableType': op.args[i].variableType,
            if (op.args[i].defaultValue != null)
              'defaultValue': op.args[i].defaultValue,
          },
      ],
    };
  }).toList();

  final types = plan._sortedModelTypes.map((type) {
    final fields = plan._modelFields[type.name]!;
    return <String, Object?>{
      'schemaName': type.name,
      'dartName': plan._typeNaming.dartName(type.name),
      'kind': type.kind,
      'fields': [
        for (final f in fields)
          <String, Object?>{
            'wireName': f.wireName,
            'dartName': f.dartName,
            'dartType': plan.modelFieldType(
              f.field,
              '类型 "${type.name}" 字段 "${f.wireName}"',
            ),
            'gqlType': f.field.gqlType,
            'isNonNull': f.field.isNonNull,
            'isList': f.field.isList,
            if (f.field.listElemNonNull != null)
              'listElemNonNull': f.field.listElemNonNull,
          },
      ],
    };
  }).toList();

  final sortedEnums = ir.enums.toList()
    ..sort((a, b) => _compareText(a.name, b.name));
  final enums = sortedEnums.map((e) {
    return <String, Object?>{
      'schemaName': e.name,
      'dartName': plan._typeNaming.dartName(e.name),
      'values': [
        for (final m in plan._enumMembers[e.name]!)
          <String, Object?>{'wire': m.wire, 'member': m.member},
      ],
    };
  }).toList();

  final entities = plan._sortedEntities.map((entity) {
    final dartName = plan._typeNaming.dartName(entity.name);
    final qeFields = plan._qeFields[entity.name]!;
    return <String, Object?>{
      'schemaName': entity.name,
      'dartName': dartName,
      'queryBuilder': '${dartName}QueryBuilder',
      'resolverField': entity.resolverField,
      'defaultFields': entity.defaultFields,
      'fields': [
        for (final f in qeFields)
          <String, Object?>{
            'wireName': f.wireName,
            'dartName': f.dartName,
            'operatorFamily': f.family,
            if (f.enumDartType != null) 'enumType': f.enumDartType,
          },
      ],
    };
  }).toList();

  final schemaNames = <String>[...plan._typeNames, ...plan._enumNames]
    ..sort(_compareText);
  final renames = SplayTreeMap<String, String>();
  for (final name in schemaNames) {
    if (plan._typeNaming.isRenamed(name)) {
      renames[name] = plan._typeNaming.dartName(name);
    }
  }

  // v4.10.174 (ADR159): authoritative REST metadata (sorted by operation field).
  final restOperations = SplayTreeMap<String, Object?>();
  for (final op in ir.operations) {
    final rest = op.rest;
    if (rest == null) continue;
    restOperations[op.field] = <String, Object?>{
      'method': rest.method,
      'route': rest.route,
      'moduleKey': rest.moduleKey,
      'moduleDefaultPrefix': rest.moduleDefaultPrefix,
      if (rest.subDomain != null) 'subDomain': rest.subDomain,
      if (rest.subDomainRoutePrefix != null)
        'subDomainRoutePrefix': rest.subDomainRoutePrefix,
      'bindings': [
        for (final b in rest.bindings)
          <String, Object?>{
            'name': b.name,
            'source': b.source,
            'wireName': b.wireName,
            'isBodyWrapper': b.isBodyWrapper,
          },
      ],
    };
  }

  final manifest = <String, Object?>{
    'manifestVersion': 1,
    'generator': '$codegenGenerator v$codegenVersion',
    'irSchemaVersion': ir.irSchemaVersion,
    'schemaVersion': ir.schemaVersion,
    'schemaHash': ir.schemaHash,
    'contractHash': ir.contractHash,
    'domain': ir.domain,
    'operations': operations,
    'types': types,
    'enums': enums,
    'queryableEntities': entities,
    'dartRenames': renames,
    'restOperations': restOperations,
  };
  return '${const JsonEncoder.withIndent('  ').convert(manifest)}\n';
}

/// Renders every generated Dart contract file keyed by file name.
Map<String, String> renderDartContract(ContractIR ir) {
  final plan = _EmitPlan(ir);
  return <String, String>{
    'contract-manifest.json': _renderManifest(plan),
    'enums.g.dart': _renderEnums(plan),
    'models.g.dart': _renderModels(plan),
    'operations.g.dart': _renderOperations(plan),
    'query_builders.g.dart': _renderQueryBuilders(plan),
    'registry.g.dart': _renderRegistry(plan),
    'services.g.dart': _renderServices(plan),
    'tkwf_contract.g.dart': _renderBarrel(plan),
  };
}
