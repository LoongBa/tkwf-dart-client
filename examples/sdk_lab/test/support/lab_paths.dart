import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';

/// Locates the sdk_lab package root (directory containing its pubspec).
Directory labRoot() {
  var current = Directory.current.absolute;
  for (var i = 0; i < 8; i++) {
    final pubspec =
        File('${current.path}${Platform.pathSeparator}pubspec.yaml');
    if (pubspec.existsSync()) {
      final text = pubspec.readAsStringSync();
      if (text.contains('name: sdk_lab')) return current;
    }
    final parent = current.parent;
    if (parent.path == current.path) break;
    current = parent;
  }
  throw StateError(
      'Unable to locate sdk_lab root from ${Directory.current.path}');
}

/// Repository root (contains `fixtures/cross-sdk-vectors.json`).
Directory repoRoot() => labRoot().parent.parent;

File contractFile(String name) => File(
      '${labRoot().path}${Platform.pathSeparator}fixtures'
      '${Platform.pathSeparator}contract${Platform.pathSeparator}$name',
    );

File generatedContractFile(String name) => File(
      '${labRoot().path}${Platform.pathSeparator}lib'
      '${Platform.pathSeparator}contract${Platform.pathSeparator}$name',
    );

String sha256HexOfBytes(List<int> bytes) => sha256.convert(bytes).toString();

String sha256HexOfFile(File file) => sha256HexOfBytes(file.readAsBytesSync());

Map<String, dynamic> readJson(File file) {
  final decoded = jsonDecode(file.readAsStringSync());
  if (decoded is! Map) {
    throw FormatException('Expected JSON object in ${file.path}');
  }
  return Map<String, dynamic>.from(decoded);
}
