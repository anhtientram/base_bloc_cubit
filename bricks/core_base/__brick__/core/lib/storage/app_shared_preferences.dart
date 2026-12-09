part of '../core.dart';

class AppSP {
  static const String environment = 'environment';
  static const String languageLocale = 'languageLocale';
  static const String exchangeRate = 'exchangeRate';
  static Future<bool> set(String key, Object? value) async {
    SharedPreferences pref = getIt.get<SharedPreferences>();
    if (value is String) {
      return pref.setString(key, value);
    }

    if (value is int) {
      return pref.setInt(key, value);
    }

    if (value is List<String>) {
      return pref.setStringList(key, value);
    }

    if (value is bool) {
      return pref.setBool(key, value);
    }

    if (value is double) {
      return pref.setDouble(key, value);
    }

    return false;
  }

  static T? get<T>(String key) {
    SharedPreferences pref = getIt.get<SharedPreferences>();

    if (!pref.containsKey(key)) {
      return null;
    }

    if (T == String) {
      return pref.getString(key) as T?;
    }

    if (T == int) {
      return pref.getInt(key) as T?;
    }

    if (T == List<String>) {
      return pref.getStringList(key) as T?;
    }

    if (T == bool) {
      return pref.getBool(key) as T?;
    }

    if (T == double) {
      return pref.getDouble(key) as T?;
    }

    return pref.get(key) as T?;
  }

  static Future<bool> remove(String key) async {
    SharedPreferences pref = getIt.get<SharedPreferences>();

    return pref.remove(key);
  }

  static Future<SharedPreferences> _prefsAsync() async {
    if (getIt.isRegistered<SharedPreferences>()) {
      return getIt.get<SharedPreferences>();
    }
    return SharedPreferences.getInstance();
  }

  /// Store item
  static Future<void> storeItem(String key, dynamic value) async {
    final prefs = await _prefsAsync();
    await prefs.setString(key, jsonEncode(value));
  }

  /// Delete item
  static Future<void> deleteItem(String key) async {
    final prefs = await _prefsAsync();
    await prefs.remove(key);
  }

  /// Retrieve item
  static Future<dynamic> retrieveItem(String key) async {
    final prefs = await _prefsAsync();
    final value = prefs.getString(key);
    if (value != null) {
      return jsonDecode(value);
    }
    return null;
  }

  /// Delete all
  static Future<void> deleteAll() async {
    final prefs = await _prefsAsync();
    await prefs.clear();
  }
}
