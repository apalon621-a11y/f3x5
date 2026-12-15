import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static const String _key = "shared_prefs_key";
  static const String _darkModeKey = "dark_mode_enabled";
  final SharedPreferences _prefs;

  SharedPrefs(this._prefs);

  Future<void> saveData(String data) => _prefs.setString(_key, data);

  String? getData() {
    return _prefs.getString(_key);
  }

  bool getDarkMode() => _prefs.getBool(_darkModeKey) ?? false;

  Future<void> saveDarkMode(bool enabled) =>
      _prefs.setBool(_darkModeKey, enabled);
}
