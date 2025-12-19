import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  SharedPreferences? preferences;

  Future<void> initializePreferencesIfNull() async {
    preferences ??= await SharedPreferences.getInstance();
  }

  Future<bool?> setInt(String key, int value) async {
    await initializePreferencesIfNull();
    return preferences?.setInt(key, value);
  }

  Future<bool?> setBool(String key, bool value) async {
    await initializePreferencesIfNull();
    return preferences?.setBool(key, value);
  }

  Future<bool?> setDouble(String key, double value) async {
    await initializePreferencesIfNull();
    return preferences?.setDouble(key, value);
  }

  Future<bool?> setString(String key, String value) async {
    await initializePreferencesIfNull();
    return preferences?.setString(key, value);
  }

  Future<bool?> setStringList(String key, List<String> value) async {
    await initializePreferencesIfNull();
    return preferences?.setStringList(key, value);
  }

  Future<int?> getInt(String key) async {
    await initializePreferencesIfNull();
    return preferences?.getInt(key);
  }

  Future<bool?> getBool(String key) async {
    await initializePreferencesIfNull();
    return preferences?.getBool(key);
  }

  Future<double?> getDouble(String key) async {
    await initializePreferencesIfNull();
    return preferences?.getDouble(key);
  }

  Future<String?> getString(String key) async {
    await initializePreferencesIfNull();
    return preferences?.getString(key);
  }

  Future<List<String>?> getStringList(String key) async {
    await initializePreferencesIfNull();
    return preferences?.getStringList(key);
  }

  Future<void> delete(String key) async {
    await initializePreferencesIfNull();
    await preferences?.remove(key);
  }

  Future<void> clear() async {
    await preferences?.clear();
  }
}
