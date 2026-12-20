import 'package:shared_preferences/shared_preferences.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Persistent [TkwfStorage] adapter over `SharedPreferences` (example app
/// only; production apps may prefer `flutter_secure_storage`).
class PrefsStorage implements TkwfStorage {
  PrefsStorage(this._prefs);

  final SharedPreferences _prefs;

  static Future<PrefsStorage> create() async {
    return PrefsStorage(await SharedPreferences.getInstance());
  }

  @override
  Future<String?> read(String key) async => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) async {
    final ok = await _prefs.setString(key, value);
    if (!ok) {
      throw StateError('SharedPreferences failed to write "$key".');
    }
  }

  @override
  Future<void> delete(String key) async {
    final ok = await _prefs.remove(key);
    if (!ok) {
      throw StateError('SharedPreferences failed to delete "$key".');
    }
  }
}
