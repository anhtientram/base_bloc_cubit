part of '../core.dart';

/// Small string helpers that are safe to use from every layer.
final class AppStringUtils {
  AppStringUtils._();

  static String? nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  static String capitalize(String value) {
    if (value.isEmpty) return value;
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }

  /// Strips Vietnamese diacritics (`đ` → `d`, etc.). Keeps other characters.
  static String removeVietnameseDiacritics(String value) {
    const vietnamese =
        'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ'
        'ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴÈÉẸẺẼÊỀẾỆỂỄÌÍỊỈĨÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠÙÚỤỦŨƯỪỨỰỬỮỲÝỴỶỸĐ';
    const ascii =
        'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd'
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIOOOOOOOOOOOOOOOOOUUUUUUUUUUUYYYYYD';
    final buffer = StringBuffer();
    for (var i = 0; i < value.length; i++) {
      final char = value[i];
      final index = vietnamese.indexOf(char);
      buffer.write(index >= 0 ? ascii[index] : char);
    }
    return buffer.toString();
  }

  /// Uppercase unsigned Vietnamese text suitable for bank transfer content.
  static String toUnsignedUpperCase(String value) {
    return removeVietnameseDiacritics(value)
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim()
        .toUpperCase();
  }

  /// Returns the lowercase extension from a local path or URL.
  ///
  /// For example, `/uploads/abc.PDF?download=1` returns `pdf`.
  static String fileExtension(String value) {
    final clean = value.trim().split('#').first.split('?').first;
    final name = clean.split(RegExp(r'[/\\]')).last.trim();
    final dot = name.lastIndexOf('.');
    if (dot <= 0 || dot == name.length - 1) return '';
    return name.substring(dot + 1).toLowerCase();
  }
}
