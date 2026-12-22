import 'dart:convert';

/// JSON decoding helpers used by generated contract code.
///
/// They throw [FormatException] with the field path on shape mismatches;
/// `TkwfService.callOperation` and `QueryBuilderBase` convert these into
/// `DomainClientError(INVALID_ARGUMENT)` at the RPC boundary.

Map<String, dynamic> tkwfDecodeMap(Object? value, String path) {
  if (value is Map) return Map<String, dynamic>.from(value);
  throw FormatException(
    '$path: expected object, got ${value.runtimeType}',
  );
}

List<Object?> tkwfDecodeList(Object? value, String path) {
  if (value is List) return List<Object?>.from(value);
  throw FormatException(
    '$path: expected list, got ${value.runtimeType}',
  );
}

List<T> tkwfDecodeListOf<T>(
  Object? value,
  String path,
  T Function(Object? item, String path) decode,
) {
  final list = tkwfDecodeList(value, path);
  final out = <T>[];
  for (var i = 0; i < list.length; i++) {
    out.add(decode(list[i], '$path[$i]'));
  }
  return out;
}

String tkwfDecodeString(Object? value, String path) {
  if (value is String) return value;
  throw FormatException(
    '$path: expected String, got ${value.runtimeType}',
  );
}

int tkwfDecodeInt(Object? value, String path) {
  if (value is int) return value;
  if (value is num && value.isFinite && value == value.truncateToDouble()) {
    return value.toInt();
  }
  throw FormatException(
    '$path: expected int, got ${value.runtimeType}',
  );
}

double tkwfDecodeDouble(Object? value, String path) {
  if (value is num) return value.toDouble();
  if (value is String) {
    final parsed = double.tryParse(value);
    if (parsed != null) return parsed;
  }
  throw FormatException(
    '$path: expected double, got ${value.runtimeType}',
  );
}

final RegExp _decimalStringPattern =
    RegExp(r'^-?(?:0|[1-9]\d*)(?:\.\d+)?(?:[eE][+-]?\d+)?$');

/// v4.10.180 (ADR162): Decimal wire is a strict decimal string (invariant).
/// JSON numbers are rejected fail-loud so old server/contract drift surfaces.
String tkwfDecodeDecimal(Object? value, String path) {
  if (value is String && _decimalStringPattern.hasMatch(value)) {
    return value;
  }
  throw FormatException(
    '$path: expected decimal string, got ${value.runtimeType}',
  );
}

bool tkwfDecodeBool(Object? value, String path) {
  if (value is bool) return value;
  throw FormatException(
    '$path: expected bool, got ${value.runtimeType}',
  );
}

DateTime tkwfDecodeDateTime(Object? value, String path) {
  if (value is DateTime) return value;
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed;
  }
  throw FormatException(
    '$path: expected DateTime string, got ${value.runtimeType}',
  );
}

/// Encodes a [DateTime] as UTC ISO-8601 (wire format for DateTime scalars).
String tkwfEncodeDateTime(DateTime value) => value.toUtc().toIso8601String();

/// Decodes nullable values inline (kept for symmetry with generated code).
T? tkwfDecodeNullable<T>(
  Object? value,
  String path,
  T Function(Object? value, String path) decode,
) {
  if (value == null) return null;
  return decode(value, path);
}

/// Encodes a value as JSON text (used by storage helpers).
String tkwfJsonEncode(Object? value) => jsonEncode(value);
