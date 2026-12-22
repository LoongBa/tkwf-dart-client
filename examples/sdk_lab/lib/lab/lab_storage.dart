import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Recording storage with programmable delays/failures for lab scenarios.
class LabRecordingStorage implements TkwfStorage {
  LabRecordingStorage({Map<String, String>? seed})
      : _values = <String, String>{...?seed};

  final Map<String, String> _values;
  int readCount = 0;
  int writeCount = 0;
  int deleteCount = 0;

  Duration readDelay = Duration.zero;
  Duration writeDelay = Duration.zero;
  Duration deleteDelay = Duration.zero;

  Object? readErrorOnce;
  Object? writeErrorOnce;
  Object? deleteErrorOnce;

  @override
  Future<String?> read(String key) async {
    readCount++;
    if (readDelay > Duration.zero) await Future<void>.delayed(readDelay);
    final error = readErrorOnce;
    if (error != null) {
      readErrorOnce = null;
      throw error;
    }
    return _values[key];
  }

  @override
  Future<void> write(String key, String value) async {
    writeCount++;
    if (writeDelay > Duration.zero) await Future<void>.delayed(writeDelay);
    final error = writeErrorOnce;
    if (error != null) {
      writeErrorOnce = null;
      throw error;
    }
    _values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    deleteCount++;
    if (deleteDelay > Duration.zero) await Future<void>.delayed(deleteDelay);
    final error = deleteErrorOnce;
    if (error != null) {
      deleteErrorOnce = null;
      throw error;
    }
    _values.remove(key);
  }

  String? peek(String key) => _values[key];

  Map<String, String> snapshot() => Map<String, String>.unmodifiable(_values);
}
