/// Parsed, validated view of `contract.ir.json`.
///
/// The Dart emitter consumes IR only (no SDL parsing, no grouping/selection
/// derivation); every rule violation fails loud with an actionable message.
library;

class ContractIR {
  ContractIR({
    required this.irSchemaVersion,
    required this.schemaVersion,
    required this.contractHash,
    required this.schemaHash,
    required this.domain,
    required this.operations,
    required this.types,
    required this.enums,
    required this.queryableEntities,
    required this.errorCodes,
    this.scalarWires,
  });

  final int irSchemaVersion;
  final int schemaVersion;
  final String contractHash;
  final String schemaHash;
  final String domain;
  final List<IrOperation> operations;
  final List<IrType> types;
  final List<IrEnum> enums;
  final List<IrQueryableEntity> queryableEntities;

  /// Error-code entries extracted into the IR (framework + consumer open
  /// codes); absent in hand-written synthetic IR defaults to an empty list.
  final List<IrErrorCode> errorCodes;

  /// v4.10.180 (ADR162): known GraphQL scalar -> wire kind map (optional for
  /// legacy IR tests; extractor emits complete fixed mapping).
  final Map<String, String>? scalarWires;
}

class IrErrorCode {
  IrErrorCode({
    required this.name,
    required this.code,
    required this.category,
    required this.description,
    required this.defaultHandling,
    required this.clientOnly,
  });

  final String name;
  final String code;
  final String category;
  final String description;
  final String defaultHandling;
  final bool clientOnly;
}

class IrOperation {
  IrOperation({
    required this.field,
    required this.kind,
    required this.service,
    required this.args,
    required this.returnType,
    required this.returnIsList,
    required this.returnIsNonNull,
    required this.returnListElemNonNull,
    required this.selection,
    required this.variableTypes,
    this.rest,
  });

  final String field;
  final String kind;
  final String service;
  final List<IrArg> args;
  final String returnType;
  final bool returnIsList;
  final bool returnIsNonNull;
  final bool? returnListElemNonNull;
  final String? selection;
  final Map<String, String> variableTypes;

  /// v4.10.174 (ADR159): authoritative REST metadata (emitted into manifest).
  final IrRest? rest;

  bool get isQuery => kind == 'query';
}

class IrRestBinding {
  IrRestBinding({
    required this.name,
    required this.source,
    required this.wireName,
    required this.isBodyWrapper,
  });

  final String name;
  final String source;
  final String wireName;
  final bool isBodyWrapper;
}

class IrRest {
  IrRest({
    required this.method,
    required this.route,
    required this.moduleKey,
    required this.moduleDefaultPrefix,
    required this.subDomain,
    required this.subDomainRoutePrefix,
    required this.exposed,
    required this.bindings,
  });

  final String method;
  final String route;
  final String moduleKey;
  final String moduleDefaultPrefix;
  final String? subDomain;
  final String? subDomainRoutePrefix;
  final bool exposed;
  final List<IrRestBinding> bindings;
}

const Map<String, String> _irRestBindingSources = {
  'route': 'Route',
  'query': 'Query',
  'body': 'Body',
  'none': 'None',
};

const Set<String> _irRestMethods = {'GET', 'POST', 'PUT', 'PATCH', 'DELETE'};

class IrArg {
  IrArg({
    required this.name,
    required this.gqlType,
    required this.isNonNull,
    required this.isList,
    required this.variableType,
    required this.listElemNonNull,
    required this.defaultValue,
  });

  final String name;
  final String gqlType;
  final bool isNonNull;
  final bool isList;
  final String variableType;
  final bool? listElemNonNull;

  /// GraphQL argument default literal from the IR, if present. When set, the
  /// generated Dart parameter is optional/nullable and omitted from the
  /// request when null so the server applies its default.
  final String? defaultValue;
}

class IrType {
  IrType({
    required this.name,
    required this.kind,
    required this.fields,
    required this.description,
  });

  final String name;
  final String kind;
  final List<IrField> fields;
  final String? description;
}

class IrField {
  IrField({
    required this.name,
    required this.gqlType,
    required this.isNonNull,
    required this.isList,
    required this.listElemNonNull,
    required this.description,
  });

  final String name;
  final String gqlType;
  final bool isNonNull;
  final bool isList;
  final bool? listElemNonNull;
  final String? description;
}

class IrEnum {
  IrEnum({required this.name, required this.values});

  final String name;
  final List<String> values;
}

class IrQueryableEntity {
  IrQueryableEntity({
    required this.name,
    required this.resolverField,
    required this.defaultFields,
    required this.fields,
  });

  final String name;
  final String resolverField;
  final List<String> defaultFields;
  final List<IrQueryableEntityField> fields;
}

class IrQueryableEntityField {
  IrQueryableEntityField({
    required this.name,
    required this.gqlType,
    required this.operatorFamily,
  });

  final String name;
  final String gqlType;
  final String operatorFamily;
}

class IrFormatError implements Exception {
  IrFormatError(this.message);
  final String message;

  @override
  String toString() => '[tkwf_dart_codegen] $message';
}

Never _fail(String message) => throw IrFormatError(message);

T _require<T>(Object? value, String context) {
  if (value is T) return value;
  _fail('$context: expected $T, got ${value.runtimeType}');
}

String _requireString(Object? value, String context,
    {bool allowEmpty = false}) {
  final str = _require<String>(value, context);
  if (!allowEmpty && str.trim().isEmpty) {
    _fail('$context: must be a non-empty string');
  }
  return str;
}

List<Object?> _requireList(Object? value, String context) =>
    _require<List<Object?>>(value, context);

String? _optionalString(Object? value, String context) {
  if (value == null) return null;
  if (value is! String) {
    _fail('$context: expected String?, got ${value.runtimeType}');
  }
  return value;
}

bool _boolOrFalse(Object? value, String context) {
  if (value == null) return false;
  return _require<bool>(value, context);
}

bool? _optionalBool(Object? value, String context) {
  if (value == null) return null;
  return _require<bool>(value, context);
}

const Set<String> _operatorFamilies = {
  'string',
  'number',
  'decimal',
  'date',
  'boolean',
  'enum',
};

/// v4.10.180 (ADR162): default known scalar wire kinds (single source mirrored
/// from ts-client `DEFAULT_SCALAR_WIRES`; pinned by codegen tests).
const Map<String, String> kDefaultScalarWires = {
  'String': 'string',
  'ID': 'string',
  'UUID': 'string',
  'Url': 'string',
  'URL': 'string',
  'Int': 'number',
  'Float': 'number',
  'Byte': 'number',
  'Short': 'number',
  'UnsignedByte': 'number',
  'Long': 'bigint',
  'Decimal': 'decimal',
  'DateTime': 'date-time',
  'LocalDate': 'date',
  'Boolean': 'boolean',
  'Any': 'any',
  'JSON': 'any',
};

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

/// Parses and validates the decoded JSON of `contract.ir.json`.
ContractIR parseContractIr(Object? raw) {
  final map = _require<Map<String, Object?>>(raw, 'IR root');
  final irSchemaVersion =
      _require<int>(map['irSchemaVersion'], 'IR.irSchemaVersion');
  if (irSchemaVersion != 1) {
    _fail('不支持的 IR（irSchemaVersion 必须为 1，实际 $irSchemaVersion）。');
  }
  final schemaVersionRaw = map['schemaVersion'];
  final int schemaVersion;
  if (schemaVersionRaw == null) {
    // Missing schemaVersion defaults to 1 (documented compat for early IR).
    schemaVersion = 1;
  } else if (schemaVersionRaw is int) {
    schemaVersion = schemaVersionRaw;
  } else {
    _fail(
      'IR.schemaVersion: expected int, got ${schemaVersionRaw.runtimeType}',
    );
  }
  if (schemaVersion < 1) {
    _fail('IR.schemaVersion 非法：$schemaVersion');
  }
  final contractHash = _requireString(map['contractHash'], 'IR.contractHash');
  final schemaHash = _requireString(map['schemaHash'], 'IR.schemaHash');
  final domain = _requireString(map['domain'], 'IR.domain');

  final rawOperations = _requireList(map['operations'], 'IR.operations');
  if (rawOperations.isEmpty) {
    _fail('IR operations 为空，无法生成 Dart 客户端契约（fail-loud）。');
  }
  final operations = <IrOperation>[];
  final seenOps = <String>{};
  for (var i = 0; i < rawOperations.length; i++) {
    final ctx = 'IR.operations[$i]';
    final opMap = _require<Map<String, Object?>>(rawOperations[i], ctx);
    final field = _requireString(opMap['field'], '$ctx.field');
    if (!seenOps.add(field)) {
      _fail('IR 存在重复操作 field "$field"');
    }
    final kind = _requireString(opMap['kind'], '$ctx.kind');
    if (kind != 'query' && kind != 'mutation') {
      _fail("IR 操作 '$field' kind 非法：$kind");
    }
    final exposure =
        _optionalString(opMap['exposureStatus'], '$ctx.exposureStatus');
    if (exposure == 'unexposed') {
      // Hidden operations are not generated (IR may carry the marker).
      continue;
    }
    final service = _requireString(opMap['service'], '$ctx.service');
    final returnType = _requireString(opMap['returnType'], '$ctx.returnType');
    final returnIsList =
        _boolOrFalse(opMap['returnIsList'], '$ctx.returnIsList');
    final returnIsNonNull = _boolOrFalse(
      opMap['returnIsNonNull'],
      '$ctx.returnIsNonNull',
    );
    final returnListElemNonNull = _optionalBool(
      opMap['returnListElemNonNull'],
      '$ctx.returnListElemNonNull',
    );
    final selectionRaw = opMap['selection'];
    if (selectionRaw != null && selectionRaw is! String) {
      _fail(
          '$ctx.selection: expected String?, got ${selectionRaw.runtimeType}');
    }
    final selection = selectionRaw is String ? selectionRaw : null;

    final rawVariableTypes = opMap['variableTypes'];
    final variableTypes = <String, String>{};
    if (rawVariableTypes != null) {
      final vtMap = _require<Map<String, Object?>>(
        rawVariableTypes,
        '$ctx.variableTypes',
      );
      vtMap.forEach((key, value) {
        final vt = _requireString(value, '$ctx.variableTypes.$key');
        variableTypes[key] = vt;
      });
    }

    final rawArgs = _requireList(opMap['args'], '$ctx.args');
    final args = <IrArg>[];
    final seenArgs = <String>{};
    for (var j = 0; j < rawArgs.length; j++) {
      final argCtx = '$ctx.args[$j]';
      final argMap = _require<Map<String, Object?>>(rawArgs[j], argCtx);
      final name = _requireString(argMap['name'], '$argCtx.name');
      if (!seenArgs.add(name)) {
        _fail("IR 操作 '$field' 存在重复参数 '$name'");
      }
      final gqlType = _requireString(argMap['gqlType'], '$argCtx.gqlType');
      final isNonNull = _boolOrFalse(argMap['isNonNull'], '$argCtx.isNonNull');
      final isList = _boolOrFalse(argMap['isList'], '$argCtx.isList');
      final variableType =
          _requireString(argMap['variableType'], '$argCtx.variableType');
      final fromOp = variableTypes[name];
      if (fromOp != null && fromOp != variableType) {
        _fail(
          "IR 操作 '$field' 参数 '$name' 的 variableType 冲突："
          "args.variableType=$variableType vs variableTypes=$fromOp",
        );
      }
      variableTypes[name] = variableType;
      final listElemNonNull = _optionalBool(
        argMap['listElemNonNull'],
        '$argCtx.listElemNonNull',
      );
      final defaultValueRaw = argMap['defaultValue'];
      if (defaultValueRaw != null && defaultValueRaw is! String) {
        _fail(
          '$argCtx.defaultValue: expected String?, '
          'got ${defaultValueRaw.runtimeType}',
        );
      }
      if (defaultValueRaw is String && defaultValueRaw.trim().isEmpty) {
        _fail('$argCtx.defaultValue: must be a non-empty string');
      }
      args.add(IrArg(
        name: name,
        gqlType: gqlType,
        isNonNull: isNonNull,
        isList: isList,
        variableType: variableType,
        listElemNonNull: listElemNonNull,
        defaultValue: defaultValueRaw as String?,
      ));
    }

    final rawRest = opMap['rest'];
    IrRest? rest;
    if (rawRest != null) {
      final restCtx = '$ctx.rest';
      final restMap = _require<Map<String, Object?>>(rawRest, restCtx);
      final method = _requireString(restMap['method'], '$restCtx.method')
          .trim()
          .toUpperCase();
      if (!_irRestMethods.contains(method)) {
        _fail("IR 操作 '$field' REST 方法 '$method' 非法"
            '（仅支持 GET/POST/PUT/PATCH/DELETE）');
      }
      final route = _requireString(restMap['route'], '$restCtx.route');
      final moduleKey = _requireString(
        restMap['moduleKey'] ?? '',
        '$restCtx.moduleKey',
        allowEmpty: true,
      );
      final moduleDefaultPrefix = _requireString(
        restMap['moduleDefaultPrefix'] ?? '',
        '$restCtx.moduleDefaultPrefix',
        allowEmpty: true,
      );
      final subDomain =
          _optionalString(restMap['subDomain'], '$restCtx.subDomain');
      final subDomainRoutePrefix = _optionalString(
        restMap['subDomainRoutePrefix'],
        '$restCtx.subDomainRoutePrefix',
      );
      final exposed = _boolOrFalse(restMap['exposed'], '$restCtx.exposed');
      final rawBindings = _requireList(
        restMap['bindings'] ?? const <Object?>[],
        '$restCtx.bindings',
      );
      final bindings = <IrRestBinding>[];
      for (var k = 0; k < rawBindings.length; k++) {
        final bCtx = '$restCtx.bindings[$k]';
        final bMap = _require<Map<String, Object?>>(rawBindings[k], bCtx);
        final bName = _requireString(bMap['name'], '$bCtx.name');
        final bWireName = _requireString(
          bMap['wireName'] ?? '',
          '$bCtx.wireName',
          allowEmpty: true,
        );
        final rawSource = _requireString(bMap['source'], '$bCtx.source').trim();
        final source = _irRestBindingSources[rawSource.toLowerCase()];
        if (source == null) {
          _fail("IR 操作 '$field' 绑定 '$bName' source '$rawSource' 非法"
              '（仅支持 Route/Query/Body/None）');
        }
        bindings.add(IrRestBinding(
          name: bName,
          source: source,
          wireName: bWireName,
          isBodyWrapper:
              _boolOrFalse(bMap['isBodyWrapper'], '$bCtx.isBodyWrapper'),
        ));
      }
      rest = IrRest(
        method: method,
        route: route,
        moduleKey: moduleKey,
        moduleDefaultPrefix: moduleDefaultPrefix,
        subDomain: subDomain,
        subDomainRoutePrefix: subDomainRoutePrefix,
        exposed: exposed,
        bindings: List.unmodifiable(bindings),
      );
    }

    operations.add(IrOperation(
      field: field,
      kind: kind,
      service: service,
      args: args,
      returnType: returnType,
      returnIsList: returnIsList,
      returnIsNonNull: returnIsNonNull,
      returnListElemNonNull: returnListElemNonNull,
      selection: selection,
      variableTypes: Map.unmodifiable(variableTypes),
      rest: rest,
    ));
  }
  if (operations.isEmpty) {
    _fail('IR 过滤 unexposed 后无可用操作（fail-loud）。');
  }

  final rawTypes = _requireList(map['types'], 'IR.types');
  final types = <IrType>[];
  final seenTypes = <String>{};
  for (var i = 0; i < rawTypes.length; i++) {
    final ctx = 'IR.types[$i]';
    final typeMap = _require<Map<String, Object?>>(rawTypes[i], ctx);
    final name = _requireString(typeMap['name'], '$ctx.name');
    if (!seenTypes.add(name)) _fail('IR 存在重复类型 "$name"');
    final kind = _requireString(typeMap['kind'], '$ctx.kind');
    if (kind != 'object' && kind != 'interface' && kind != 'input') {
      _fail('IR 类型 "$name" kind 非法：$kind（仅支持 object|interface|input）');
    }
    final rawFields = _requireList(typeMap['fields'], '$ctx.fields');
    final fields = <IrField>[];
    final seenFields = <String>{};
    for (var j = 0; j < rawFields.length; j++) {
      final fCtx = '$ctx.fields[$j]';
      final fMap = _require<Map<String, Object?>>(rawFields[j], fCtx);
      final fName = _requireString(fMap['name'], '$fCtx.name');
      if (!seenFields.add(fName)) {
        _fail('IR 类型 "$name" 存在重复字段 "$fName"');
      }
      final gqlType = _requireString(fMap['gqlType'], '$fCtx.gqlType');
      final isNonNull = _boolOrFalse(fMap['isNonNull'], '$fCtx.isNonNull');
      final isList = _boolOrFalse(fMap['isList'], '$fCtx.isList');
      final listElemNonNull = _optionalBool(
        fMap['listElemNonNull'],
        '$fCtx.listElemNonNull',
      );
      final description =
          _optionalString(fMap['description'], '$fCtx.description');
      fields.add(IrField(
        name: fName,
        gqlType: gqlType,
        isNonNull: isNonNull,
        isList: isList,
        listElemNonNull: listElemNonNull,
        description: description,
      ));
    }
    types.add(IrType(
      name: name,
      kind: kind,
      fields: List.unmodifiable(fields),
      description: _optionalString(typeMap['description'], '$ctx.description'),
    ));
  }

  final rawEnums = _requireList(map['enums'], 'IR.enums');
  final enums = <IrEnum>[];
  final seenEnums = <String>{};
  for (var i = 0; i < rawEnums.length; i++) {
    final ctx = 'IR.enums[$i]';
    final enumMap = _require<Map<String, Object?>>(rawEnums[i], ctx);
    final name = _requireString(enumMap['name'], '$ctx.name');
    if (!seenEnums.add(name)) _fail('IR 存在重复枚举 "$name"');
    if (seenTypes.contains(name)) {
      _fail('IR 名称 "$name" 同时被类型和枚举使用');
    }
    final rawValues = _requireList(enumMap['values'], '$ctx.values');
    final values = <String>[];
    for (var j = 0; j < rawValues.length; j++) {
      final value = _requireString(rawValues[j], '$ctx.values[$j]');
      if (!RegExp(r'^[A-Za-z][A-Za-z0-9_]*$').hasMatch(value)) {
        _fail('IR 枚举 "$name" 成员值非法：$value');
      }
      if (values.contains(value)) {
        _fail('IR 枚举 "$name" 存在重复成员值：$value');
      }
      values.add(value);
    }
    if (values.isEmpty) {
      _fail('IR 枚举 "$name" values 为空（fail-loud）');
    }
    enums.add(IrEnum(name: name, values: List.unmodifiable(values)));
  }

  final enumNames = seenEnums;
  final rawQueryables =
      _requireList(map['queryableEntities'], 'IR.queryableEntities');
  final queryables = <IrQueryableEntity>[];
  final seenQueryables = <String>{};
  for (var i = 0; i < rawQueryables.length; i++) {
    final ctx = 'IR.queryableEntities[$i]';
    final entityMap = _require<Map<String, Object?>>(rawQueryables[i], ctx);
    final name = _requireString(entityMap['name'], '$ctx.name');
    if (!seenQueryables.add(name)) _fail('IR 存在重复可查询实体 "$name"');
    if (!seenTypes.contains(name)) {
      _fail('IR 可查询实体 "$name" 不在 types 中（fail-loud）');
    }
    final resolverField = _requireString(
      entityMap['resolverField'],
      '$ctx.resolverField',
    );
    final rawDefault =
        _requireList(entityMap['defaultFields'], '$ctx.defaultFields');
    final defaultFields = <String>[];
    for (var j = 0; j < rawDefault.length; j++) {
      final df = _requireString(rawDefault[j], '$ctx.defaultFields[$j]');
      if (defaultFields.contains(df)) {
        _fail('IR 可查询实体 "$name" defaultFields 重复：$df');
      }
      defaultFields.add(df);
    }
    if (defaultFields.isEmpty) {
      _fail('IR 可查询实体 "$name" 缺少 defaultFields（禁止启发式回退，fail-loud）。');
    }
    final rawFields = _requireList(entityMap['fields'], '$ctx.fields');
    if (rawFields.isEmpty) {
      _fail("IR 可查询实体 '$name' fields 为空 → fail-loud。");
    }
    final fields = <IrQueryableEntityField>[];
    final seenFields = <String>{};
    for (var j = 0; j < rawFields.length; j++) {
      final fCtx = '$ctx.fields[$j]';
      final fMap = _require<Map<String, Object?>>(rawFields[j], fCtx);
      final fName = _requireString(fMap['name'], '$fCtx.name');
      if (!seenFields.add(fName)) {
        _fail('IR 可查询实体 "$name" 存在重复字段 "$fName"');
      }
      final gqlType = _requireString(fMap['gqlType'], '$fCtx.gqlType');
      final family =
          _requireString(fMap['operatorFamily'], '$fCtx.operatorFamily');
      if (!_operatorFamilies.contains(family)) {
        _fail('IR 可查询实体 "$name" 字段 "$fName" operatorFamily 非法：$family');
      }
      if (family == 'enum' && !enumNames.contains(_namedType(gqlType))) {
        _fail(
          'IR 可查询实体 "$name" 字段 "$fName" 为 enum 家族，但 "$gqlType" 不是已知枚举',
        );
      }
      fields.add(IrQueryableEntityField(
        name: fName,
        gqlType: gqlType,
        operatorFamily: family,
      ));
    }
    final modelFieldNames = types
        .firstWhere((t) => t.name == name)
        .fields
        .map((f) => f.name)
        .toSet();
    for (final df in defaultFields) {
      if (!fields.any((f) => f.name == df)) {
        _fail('IR 可查询实体 "$name" defaultFields 含未声明字段 "$df"（fail-loud）');
      }
      if (!modelFieldNames.contains(df)) {
        _fail('IR 可查询实体 "$name" defaultFields 字段 "$df" 不在类型定义中（fail-loud）');
      }
    }
    queryables.add(IrQueryableEntity(
      name: name,
      resolverField: resolverField,
      defaultFields: List.unmodifiable(defaultFields),
      fields: List.unmodifiable(fields),
    ));
  }

  final rawErrorCodes = map['errorCodes'];
  final errorCodes = <IrErrorCode>[];
  if (rawErrorCodes != null) {
    final list = _requireList(rawErrorCodes, 'IR.errorCodes');
    final seenCodes = <String>{};
    for (var i = 0; i < list.length; i++) {
      final ctx = 'IR.errorCodes[$i]';
      final ecMap = _require<Map<String, Object?>>(list[i], ctx);
      final name = _requireString(ecMap['name'], '$ctx.name');
      final code = _requireString(ecMap['code'], '$ctx.code');
      if (!seenCodes.add(code)) {
        _fail('IR 存在重复错误码 "$code"');
      }
      final category = ecMap['category'] == null
          ? 'business'
          : _requireString(ecMap['category'], '$ctx.category');
      final description = ecMap['description'] == null
          ? ''
          : _requireString(
              ecMap['description'],
              '$ctx.description',
              allowEmpty: true,
            );
      final defaultHandling = ecMap['defaultHandling'] == null
          ? 'showMessage'
          : _requireString(ecMap['defaultHandling'], '$ctx.defaultHandling');
      final clientOnly = _boolOrFalse(ecMap['clientOnly'], '$ctx.clientOnly');
      errorCodes.add(IrErrorCode(
        name: name,
        code: code,
        category: category,
        description: description,
        defaultHandling: defaultHandling,
        clientOnly: clientOnly,
      ));
    }
  }

  Map<String, String>? scalarWires;
  final rawScalarWires = map['scalarWires'];
  if (rawScalarWires != null) {
    if (rawScalarWires is! Map) {
      _fail(
          'IR.scalarWires: expected object, got ${rawScalarWires.runtimeType}');
    }
    final wires = <String, String>{};
    for (final key in kDefaultScalarWires.keys) {
      if (!rawScalarWires.containsKey(key)) {
        _fail('IR.scalarWires 缺少已知标量 "$key"（fail-loud）');
      }
    }
    for (final entry in rawScalarWires.entries) {
      final key = entry.key;
      if (key is! String || !kDefaultScalarWires.containsKey(key)) {
        _fail('IR.scalarWires 含未知标量 "$key"（fail-loud）');
      }
      final value = entry.value;
      if (value is! String || !_scalarWireKinds.contains(value)) {
        _fail('IR.scalarWires.$key 非法：$value（fail-loud）');
      }
      wires[key] = value;
    }
    scalarWires = Map.unmodifiable(wires);
  }

  return ContractIR(
    irSchemaVersion: irSchemaVersion,
    schemaVersion: schemaVersion,
    contractHash: contractHash,
    schemaHash: schemaHash,
    domain: domain,
    operations: List.unmodifiable(operations),
    types: List.unmodifiable(types),
    enums: List.unmodifiable(enums),
    queryableEntities: List.unmodifiable(queryables),
    errorCodes: List.unmodifiable(errorCodes),
    scalarWires: scalarWires,
  );
}

/// Strips GraphQL list/non-null wrappers: `[Foo!]!` → `Foo`.
String namedType(String gqlType) => _namedType(gqlType);

String _namedType(String gqlType) {
  var value = gqlType.trim();
  while (value.endsWith('!')) {
    value = value.substring(0, value.length - 1).trim();
  }
  if (value.startsWith('[') && value.endsWith(']')) {
    value = value.substring(1, value.length - 1).trim();
    while (value.endsWith('!')) {
      value = value.substring(0, value.length - 1).trim();
    }
  }
  return value;
}
