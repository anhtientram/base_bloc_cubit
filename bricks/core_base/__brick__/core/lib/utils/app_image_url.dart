part of '../core.dart';

/// Turns a stored image or attachment path into a loadable URL.
final class AppImageUrl {
  AppImageUrl._();

  static String resolve(String? value) {
    final path = value?.trim() ?? '';
    if (path.isEmpty) return '';
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    final base = AppEnvironment.current.baseUrl.replaceAll(RegExp(r'/+$'), '');
    final normalized = path.startsWith('/') ? path : '/$path';
    if (normalized.startsWith('/uploads/')) return '$base$normalized';
    return '$base/uploads$normalized';
  }

  static String? resolveOrNull(String? value) {
    final resolved = resolve(value);
    return resolved.isEmpty ? null : resolved;
  }

  static String? resolvePrimary({String? img, String? thumbnail}) =>
      resolveOrNull(img) ?? resolveOrNull(thumbnail);

  static String? resolveFallback({String? img, String? thumbnail}) {
    final primary = resolvePrimary(img: img, thumbnail: thumbnail);
    final secondary = resolveOrNull(thumbnail) ?? resolveOrNull(img);
    if (secondary == null || secondary == primary) return null;
    return secondary;
  }
}
