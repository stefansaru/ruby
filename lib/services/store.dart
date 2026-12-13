import 'package:shared_preferences/shared_preferences.dart';

/// Where the app keeps the little it remembers: text by key. Behind an
/// interface so the screens and tests never touch the phone's storage
/// directly.
abstract class KeyValueStore {
  String? read(String key);
  Future<void> write(String key, String value);

  /// Forgets [key]: [read] gives null after it.
  Future<void> remove(String key);
}

/// Forgets everything when the app closes. The default, and what tests use.
class MemoryStore implements KeyValueStore {
  final Map<String, String> _values = <String, String>{};

  @override
  String? read(String key) => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> remove(String key) async => _values.remove(key);
}

/// Kept on the device.
class PrefsStore implements KeyValueStore {
  PrefsStore._(this._prefs);
  final SharedPreferences _prefs;

  static Future<PrefsStore> open() async =>
      PrefsStore._(await SharedPreferences.getInstance());

  /// The text kept under [key], or null: also when what is kept there is
  /// not text (a number or a list left by another version or a plugin),
  /// which `getString` would throw on (2026-12-13, stage 5: corrupt data
  /// never stops the game).
  @override
  String? read(String key) {
    final kept = _prefs.get(key);
    return kept is String ? kept : null;
  }

  @override
  Future<void> write(String key, String value) => _prefs.setString(key, value);

  @override
  Future<void> remove(String key) => _prefs.remove(key);
}
