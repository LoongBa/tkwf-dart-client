/// Dart identifier escaping and naming rules for the contract emitter.
///
/// Single source of truth for reserved words, core/SDK type collisions and
/// enum member conversion. Generated code never relies on heuristic renaming
/// at runtime (P7).
library;

/// Words that cannot be used as plain identifiers in Dart (reserved words,
/// built-in identifiers and contextual keywords that break generated members).
const Set<String> dartReservedWords = {
  'abstract',
  'as',
  'assert',
  'async',
  'await',
  'base',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'covariant',
  'default',
  'deferred',
  'do',
  'dynamic',
  'else',
  'enum',
  'export',
  'extends',
  'extension',
  'external',
  'factory',
  'false',
  'final',
  'finally',
  'for',
  'Function',
  'get',
  'hide',
  'if',
  'implements',
  'import',
  'in',
  'interface',
  'is',
  'late',
  'library',
  'mixin',
  'new',
  'null',
  'of',
  'on',
  'operator',
  'part',
  'required',
  'rethrow',
  'return',
  'sealed',
  'set',
  'show',
  'static',
  'super',
  'switch',
  'sync',
  'this',
  'throw',
  'true',
  'try',
  'typedef',
  'var',
  'void',
  'when',
  'while',
  'with',
  'yield',
  // Not Dart keywords, but reserved by the generated member contract.
  'type',
};

/// `dart:core` / `dart:async` type names that generated types must not shadow.
const Set<String> dartCoreTypeNames = {
  'Object',
  'String',
  'int',
  'double',
  'bool',
  'num',
  'Null',
  'Never',
  'Dynamic',
  'DateTime',
  'Duration',
  'RegExp',
  'Uri',
  'Exception',
  'Error',
  'AssertionError',
  'ArgumentError',
  'FormatException',
  'StateError',
  'UnsupportedError',
  'UnimplementedError',
  'RangeError',
  'TypeError',
  'NoSuchMethodError',
  'StackTrace',
  'Type',
  'Symbol',
  'Map',
  'List',
  'Set',
  'Iterable',
  'Iterator',
  'Future',
  'FutureOr',
  'Stream',
  'Completer',
  'Timer',
  'Zone',
  'Enum',
  'Comparable',
  'Pattern',
  'Match',
  'BigInt',
  'Runes',
  'StringBuffer',
};

/// Public runtime SDK names (barrel exports) that generated contract types
/// must not collide with.
const Set<String> sdkRuntimeTypeNames = {
  'TkwfAuthState',
  'TkwfAuthUninitialized',
  'TkwfAuthRestoring',
  'TkwfAuthUnauthenticated',
  'TkwfSessionKeyAuth',
  'TkwfExternalJwtAuth',
  'BaseHttpTransport',
  'ParsedErrorMeta',
  'TkwfCancelToken',
  'TkwfStorage',
  'InMemoryStorage',
  'TkwfContext',
  'TkwfContextDelegate',
  'TkwfService',
  'TkwfServiceFactory',
  'TkwfQueryBuilderFactory',
  'TkwfContracts',
  'TkwfCryptoApi',
  'AuthCrypto',
  'DomainClientUser',
  'TkwfHostBridge',
  'DomainClientError',
  'TkwfErrorCodes',
  'TkwfEventBus',
  'RpcEventData',
  'GraphQLTransport',
  'TkwfHost',
  'TkwfOptions',
  'TkwfHeartbeatConfig',
  'TkwfTransportType',
  'MockTransport',
  'TkwfMockTransport',
  'TkwfMockHandler',
  'tkwfMockError',
  'TkwfLoginPayload',
  'TkwfChallengeResponse',
  'TkwfRegisterResult',
  'TkwfPingResult',
  'QueryBuilderBase',
  'PredicateNode',
  'LeafNode',
  'CompoundNode',
  'GroupBuilder',
  'FieldOperators',
  'StringFieldOperators',
  'NumberFieldOperators',
  'DateFieldOperators',
  'BooleanFieldOperators',
  'EnumFieldOperators',
  'SortNode',
  'SelectFieldToken',
  'TkwfPageInfoData',
  'TkwfPagedResponse',
  'TkwfSortDirection',
  'TkwfRequest',
  'TkwfOperation',
  'TkwfOperationKind',
  'ExternalLoginResult',
  'TkwfUploadFile',
  'TkwfTransport',
  'TkwfRawGraphQLTransport',
  'TkwfExternalLoginTransport',
  'TkwfUploadTransport',
  'TkwfRetryConfig',
  'RequestContext',
  'ResponseContext',
  'TkwfSignContext',
  'TkwfSignHandler',
  'TkwfRequestInterceptor',
  'TkwfResponseInterceptor',
  'TransportOptions',
  'TkwfRestTransport',
  'TkwfSession',
  'ExternalSession',
  'TenantScopeValue',
  'TenantInherit',
  'TenantSuppress',
  'TenantSpecific',
  'TkwfTenantScope',
  // Generated infrastructure names.
  'TkwfOperations',
  'TkwfServerErrorCodes',
  'tkwfContracts',
};

/// Type names that generated schema models/enums must not use directly.
const Set<String> reservedGeneratedTypeNames = {
  ...dartReservedWords,
  ...dartCoreTypeNames,
  ...sdkRuntimeTypeNames,
};

/// Member names generated on models (fields + generated helper members).
const Set<String> _modelMemberReserved = {
  ...dartReservedWords,
  ...dartCoreTypeNames,
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
  'fromJson',
  'toJson',
  'wireName',
  'wireNames',
};

/// Member names reserved for enum declarations.
const Set<String> _enumMemberReserved = {
  ...dartReservedWords,
  ...dartCoreTypeNames,
  'values',
  'index',
  'name',
  'wireValue',
  'fromWire',
  'toJson',
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
};

/// Method/parameter names reserved on generated services and query builders.
const Set<String> _serviceMemberReserved = {
  ...dartReservedWords,
  'context',
  'callOperation',
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
};

const Set<String> _argumentReserved = {
  ...dartReservedWords,
  'cancel',
  'cancelToken',
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
};

bool _isValidIdentifier(String value) {
  return RegExp(r'^[A-Za-z_][A-Za-z0-9_]*$').hasMatch(value);
}

String _withSuffix(String name) {
  var candidate = '${name}_';
  while (!_isValidIdentifier(candidate)) {
    candidate = '${candidate}_';
  }
  return candidate;
}

/// Escapes an identifier: invalid characters become `_` (a leading digit is
/// prefixed with `_`), then reserved words get a `_` suffix until free.
String escapeIdentifier(String name, Iterable<String> reserved) {
  final set = reserved is Set<String> ? reserved : reserved.toSet();
  final source = name.isEmpty ? '_' : name;
  final buffer = StringBuffer();
  for (var i = 0; i < source.length; i++) {
    final ch = source[i];
    final valid = RegExp(r'[A-Za-z0-9_]').hasMatch(ch);
    if (i == 0 && RegExp(r'[0-9]').hasMatch(ch)) buffer.write('_');
    buffer.write(valid ? ch : '_');
  }
  var candidate = buffer.toString();
  if (!_isValidIdentifier(candidate)) candidate = 'x_';
  if (candidate.startsWith('_')) candidate = 'x$candidate';
  while (set.contains(candidate)) {
    candidate = _withSuffix(candidate);
  }
  return candidate;
}

String escapeModelField(String name, String ownerName) {
  var candidate = escapeIdentifier(name, _modelMemberReserved);
  while (candidate == ownerName) {
    candidate = '${candidate}_';
  }
  return candidate;
}

String escapeEnumMember(String name, Set<String> used) {
  var candidate = escapeIdentifier(name, _enumMemberReserved);
  while (used.contains(candidate)) {
    candidate = '${candidate}_';
  }
  return candidate;
}

String escapeServiceMethod(String name) =>
    escapeIdentifier(name, _serviceMemberReserved);

String escapeArgument(String name) => escapeIdentifier(name, _argumentReserved);

String escapeQueryMember(String name, Set<String> used) {
  var candidate = escapeIdentifier(name, {
    ...dartReservedWords,
    'hashCode',
    'runtimeType',
    'toString',
    'noSuchMethod',
    'wireName',
  });
  while (used.contains(candidate)) {
    candidate = '${candidate}_';
  }
  return candidate;
}

String escapeOperationConstant(String name, Set<String> used) {
  var candidate = escapeIdentifier(name, {
    ...dartReservedWords,
    'hashCode',
    'runtimeType',
    'toString',
    'noSuchMethod',
  });
  while (used.contains(candidate)) {
    candidate = '${candidate}_';
  }
  return candidate;
}

String lowerFirst(String value) {
  if (value.isEmpty) return value;
  return value[0].toLowerCase() + value.substring(1);
}

String upperFirst(String value) {
  if (value.isEmpty) return value;
  return value[0].toUpperCase() + value.substring(1);
}

/// Converts an `UPPER_SNAKE` enum wire value to lowerCamelCase.
String enumValueToCamel(String wireValue) {
  final parts = wireValue
      .split('_')
      .where((part) => part.isNotEmpty)
      .map((part) => part.toLowerCase())
      .toList();
  if (parts.isEmpty) return '';
  final buffer = StringBuffer(parts.first);
  for (final part in parts.skip(1)) {
    buffer.write(upperFirst(part));
  }
  return buffer.toString();
}

/// Single-source generated type rename: schema name → Dart class/enum name.
///
/// Collisions with Dart keywords/core/SDK runtime names get a `Model` suffix
/// (e.g. schema `Exception` → `ExceptionModel`) so importing the generated
/// barrel never shadows `dart:core`.
class TypeNaming {
  TypeNaming(Iterable<String> schemaTypeNames) {
    for (final name in schemaTypeNames) {
      if (_bySchema.containsKey(name)) continue;
      var candidate = name;
      if (reservedGeneratedTypeNames.contains(candidate)) {
        candidate = '${candidate}Model';
      }
      while (reservedGeneratedTypeNames.contains(candidate) ||
          _usedByDart.contains(candidate)) {
        candidate = '${candidate}_';
      }
      _bySchema[name] = candidate;
      _usedByDart.add(candidate);
    }
  }

  final Map<String, String> _bySchema = {};
  final Set<String> _usedByDart = {};

  bool isRenamed(String schemaName) =>
      _bySchema.containsKey(schemaName) && _bySchema[schemaName] != schemaName;

  String dartName(String schemaName) {
    final mapped = _bySchema[schemaName];
    if (mapped == null) {
      throw StateError('Unknown schema type "$schemaName"');
    }
    return mapped;
  }

  Set<String> get allDartNames => _usedByDart;
}

/// Renders a safely escaped single-quoted Dart string literal.
String dartStringLiteral(String value) {
  final buffer = StringBuffer("'");
  for (final rune in value.runes) {
    switch (rune) {
      case 0x5C:
        buffer.write(r'\\');
      case 0x27:
        buffer.write(r"\'");
      case 0x24:
        buffer.write(r'\$');
      case 0x0A:
        buffer.write(r'\n');
      case 0x0D:
        buffer.write(r'\r');
      case 0x09:
        buffer.write(r'\t');
      default:
        buffer.write(String.fromCharCode(rune));
    }
  }
  buffer.write("'");
  return buffer.toString();
}
