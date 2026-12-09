part of '../core.dart';

/// Keeps percentage inputs in the inclusive 0–100 range while typing.
final class AppPercentageFormatter {
  AppPercentageFormatter._();

  static final TextInputFormatter inputFormatter =
      TextInputFormatter.withFunction((oldValue, newValue) {
        final normalized = _normalize(newValue.text);
        if (normalized.isEmpty) {
          return newValue.copyWith(
            text: '',
            selection: const TextSelection.collapsed(offset: 0),
          );
        }

        final parsed = double.tryParse(normalized);
        if (parsed != null && parsed > 100) {
          return const TextEditingValue(
            text: '100',
            selection: TextSelection.collapsed(offset: 3),
          );
        }

        if (normalized == newValue.text) return newValue;
        return TextEditingValue(
          text: normalized,
          selection: TextSelection.collapsed(offset: normalized.length),
        );
      });

  static String _normalize(String value) {
    final buffer = StringBuffer();
    var hasSeparator = false;
    for (final character in value.replaceAll(',', '.').split('')) {
      if (character == '.') {
        if (hasSeparator) continue;
        hasSeparator = true;
        buffer.write(character);
      } else if (RegExp(r'\d').hasMatch(character)) {
        buffer.write(character);
      }
    }
    return buffer.toString();
  }
}
