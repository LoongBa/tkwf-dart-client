/// Async key-value storage abstraction. Real apps adapt secure storage
/// (e.g. `flutter_secure_storage`); tests use [InMemoryStorage].
abstract class TkwfStorage {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Future<void> delete(String key);
}

/// In-memory storage with optional [seed] (test / preview use).
class InMemoryStorage implements TkwfStorage {
  InMemoryStorage({Map<String, String>? seed}) : _values = {...?seed};

  final Map<String, String> _values;

  int readCount = 0;
  int writeCount = 0;
  int deleteCount = 0;

  @override
  Future<String?> read(String key) async {
    readCount++;
    return _values[key];
  }

  @override
  Future<void> write(String key, String value) async {
    writeCount++;
    _values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    deleteCount++;
    _values.remove(key);
  }

  /// Test helper to inspect raw contents without affecting counters.
  String? peek(String key) => _values[key];
}
