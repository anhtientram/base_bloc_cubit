part of '../core.dart';

final class AppCaching {
  AppCaching._privateConstructor();

  static final AppCaching _instance = AppCaching._privateConstructor();

  factory AppCaching() {
    return _instance;
  }

  final Map<String, dynamic> _cache = {};

  bool containsKey(String key) {
    return _cache.containsKey(key);
  }

  T? get<T>(String key) {
    final value = _cache[key];
    return value is T ? value : null;
  }

  void set(String key, dynamic value) {
    if (containsKey(key)) {
      remove(key);
    }

    _cache[key] = value;
  }

  void remove(String key) {
    _cache.remove(key);
  }

  /// Removes entries matching [test], allowing modules to clear only their
  /// own namespace without affecting unrelated in-memory cache entries.
  void removeWhere(bool Function(String key, dynamic value) test) {
    final keys = _cache.keys
        .where((key) => test(key, _cache[key]))
        .toList(growable: false);
    for (final key in keys) {
      _cache.remove(key);
    }
  }

  void clear() {
    _cache.clear();
  }
}
