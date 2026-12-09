part of '../core.dart';

/// Currency formatting shared by all app modules.
///
/// Keep locale and grouping rules in one place so presentation code does not
/// create its own [NumberFormat] instances.
final class AppCurrencyFormatter {
  AppCurrencyFormatter._();

  static final NumberFormat _currency = NumberFormat('#,##0', 'en_US');
  static final NumberFormat _decimal = NumberFormat('#,##0.###', 'vi_VN');
  static final NumberFormat _vietnameseCurrency = NumberFormat(
    '#,##0',
    'vi_VN',
  );
  static final NumberFormat _vietnameseCompactCurrency = NumberFormat(
    '#,##0.##',
    'vi_VN',
  );
  static const List<(double, String)> _compactUnits = [
    (1e3, 'K'),
    (1e6, 'M'),
    (1e9, 'B'),
    (1e12, 'T'),
  ];
  static const List<(double, String)> _vietnameseCompactUnits = [
    (1e3, ' ngàn'),
    (1e6, ' triệu'),
    (1e9, ' tỷ'),
    (1e12, ' ngàn tỷ'),
    (1e15, ' triệu tỷ'),
    (1e18, ' ngàn triệu tỷ'),
  ];

  /// Formats a numeric text value while it is being entered.
  ///
  /// The returned value is empty when there are no digits so fields can use
  /// their hint (for example, `0`) instead of storing a real zero.
  static String formatInput(String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';

    final normalized = digits.replaceFirst(RegExp(r'^0+(?=\d)'), '');
    final groups = <String>[];
    for (var end = normalized.length; end > 0; end -= 3) {
      final start = end - 3 < 0 ? 0 : end - 3;
      groups.insert(0, normalized.substring(start, end));
    }
    return groups.join(',');
  }

  /// Parses a currency input by keeping only its digits.
  ///
  /// This matches [formatInput], where `,` is used as a thousands separator.
  /// Empty or invalid input is treated as zero.
  static double parseCurrency(String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    return double.tryParse(digits) ?? 0;
  }

  /// Parses a decimal input and accepts either `.` or `,` as the separator.
  /// Empty or invalid input is treated as zero.
  static double parseDecimal(String value) => tryParseDecimal(value) ?? 0;

  /// Parses a decimal input without replacing invalid input with zero.
  static double? tryParseDecimal(String value) =>
      double.tryParse(value.trim().replaceAll(',', '.'));

  /// Formatter for numeric text fields that display comma thousands
  /// separators while retaining only digits in the entered value.
  static final TextInputFormatter inputFormatter =
      TextInputFormatter.withFunction((oldValue, newValue) {
        final formatted = formatInput(newValue.text);
        final cursorPosition = newValue.selection.baseOffset < 0
            ? 0
            : newValue.selection.baseOffset > newValue.text.length
            ? newValue.text.length
            : newValue.selection.baseOffset;
        final digitsBeforeCursor = newValue.text
            .substring(0, cursorPosition)
            .replaceAll(RegExp(r'[^0-9]'), '')
            .length;
        final formattedCursor = _cursorOffset(formatted, digitsBeforeCursor);

        return TextEditingValue(
          text: formatted,
          selection: TextSelection.collapsed(offset: formattedCursor),
        );
      });

  static int _cursorOffset(String value, int digitCount) {
    if (digitCount <= 0) return 0;
    var digits = 0;
    for (var index = 0; index < value.length; index++) {
      if (RegExp(r'[0-9]').hasMatch(value[index])) digits++;
      if (digits >= digitCount) return index + 1;
    }
    return value.length;
  }

  static String format(num? value, {String fallback = '0'}) {
    if (value == null) return fallback;
    return _currency.format(value);
  }

  /// Formats quantities and weights using Vietnamese grouping and decimal
  /// separators while keeping up to three meaningful decimal places.
  static String formatDecimal(num? value, {String fallback = '0'}) {
    if (value == null) return fallback;
    return _decimal.format(value);
  }

  /// Formats a decimal with a fixed number of fraction digits using
  /// Vietnamese separators.
  ///
  /// Example: `0` with three fraction digits becomes `0,000`.
  static String formatFixedDecimal(
    num? value, {
    int decimalDigits = 3,
    String fallback = '0',
  }) {
    if (value == null) return fallback;
    final digits = decimalDigits < 0 ? 0 : decimalDigits;
    final fractionPattern = digits == 0
        ? ''
        : '.${List.filled(digits, '0').join()}';
    return NumberFormat('#,##0$fractionPattern', 'vi_VN').format(value);
  }

  /// Formats large values for compact chart labels and tooltips.
  ///
  /// Examples: `14,000,000` becomes `14M` and `1,500,000` becomes `1.5M`.
  /// Values below one thousand keep the regular grouped-number format.
  static String formatCompact(num? value, {String fallback = '0'}) {
    return _formatCompact(value, units: _compactUnits, fallback: fallback);
  }

  /// Formats large values using familiar Vietnamese money units.
  ///
  /// Examples: `14,000,000` becomes `14 triệu` and `1,500,000` becomes
  /// `1.5 triệu`.
  static String formatVietnameseCompact(num? value, {String fallback = '0'}) {
    return _formatCompact(
      value,
      units: _vietnameseCompactUnits,
      fallback: fallback,
    ).replaceFirst('.', ',');
  }

  /// Formats Vietnamese currency compactly without abbreviating thousands.
  ///
  /// Examples: `100000` becomes `100.000 đ`, `1500000` becomes `1,5 tr`,
  /// `4730000000` becomes `4,73 tỷ`, and `1000000000000` becomes
  /// `1.000 tỷ`.
  static String formatVietnameseCurrencyCompact(
    num? value, {
    String fallback = '0 đ',
  }) {
    if (value == null) return fallback;

    final amount = value.toDouble();
    final absolute = amount.abs();
    if (absolute < 1e6) {
      return '${_vietnameseCurrency.format(amount)} đ';
    }

    final double divisor;
    final String suffix;
    if (absolute >= 1e15) {
      divisor = 1e15;
      suffix = ' tr tỷ';
    } else if (absolute >= 1e9) {
      divisor = 1e9;
      suffix = ' tỷ';
    } else {
      divisor = 1e6;
      suffix = ' tr';
    }

    return '${_vietnameseCompactCurrency.format(amount / divisor)}$suffix';
  }

  static String _formatCompact(
    num? value, {
    required List<(double, String)> units,
    required String fallback,
  }) {
    if (value == null) return fallback;

    final amount = value.toDouble();
    final absolute = amount.abs();
    if (absolute < units.first.$1) return format(value);

    var unitIndex = 0;
    for (var index = 1; index < units.length; index++) {
      if (absolute < units[index].$1) break;
      unitIndex = index;
    }

    var scaled = amount / units[unitIndex].$1;
    var fractionDigits = scaled.abs() >= 100 ? 0 : 1;
    var rounded = double.parse(scaled.toStringAsFixed(fractionDigits));
    if (rounded.abs() >= 1000 && unitIndex < units.length - 1) {
      unitIndex++;
      scaled = amount / units[unitIndex].$1;
      fractionDigits = scaled.abs() >= 100 ? 0 : 1;
      rounded = double.parse(scaled.toStringAsFixed(fractionDigits));
    }

    final number = rounded == rounded.truncateToDouble()
        ? rounded.toInt().toString()
        : rounded.toString();
    return '$number${units[unitIndex].$2}';
  }
}
