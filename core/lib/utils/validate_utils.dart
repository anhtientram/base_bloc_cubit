part of '../core.dart';

class ValidateUtils {
  static bool userName(String value) {
    String pattern =
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[@$!%*#?&]).{2,50}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }

  static bool validateStructure(String value) {
    String pattern =
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[@$!%*#?&]).{8,50}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }

  static bool validateEmail(String value) => isEmail(value);

  /// Vietnamese mobile number: 10 digits starting with 03, 05, 07, 08, or 09.
  /// Spaces and a leading 84 are normalized before the check.
  static bool validatePhone(String value) => isPhone(value);

  /// Same rule as employee create: 8+ characters, one lowercase, one uppercase,
  /// one digit, and one non-alphanumeric character.
  static bool isStrongPassword(String value) {
    return value.length >= 8 &&
        RegExp('[a-z]').hasMatch(value) &&
        RegExp('[A-Z]').hasMatch(value) &&
        RegExp(r'\d').hasMatch(value) &&
        RegExp(r'[^A-Za-z0-9]').hasMatch(value);
  }

  static bool validatePassword(String value) => isStrongPassword(value);

  static bool validateConfirmPass(String pass, String passAgain) =>
      pass == passAgain;

  static bool validateName(String name) =>
      name.isNotEmpty && name.length <= 100;

  static bool validateUsername(String userName) {
    if (userName.length >= 50 || userName.length <= 1) return false;
    return RegExp(r'^[a-zA-Z0-9_\.]+$').hasMatch(userName);
  }

  static bool isEmail(String value) => RegexUtils.isEmailValid(value.trim());

  static String normalizePhone(String value) {
    var digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('84') && digits.length == 11) {
      digits = '0${digits.substring(2)}';
    }
    return digits;
  }

  static bool isPhone(String value) =>
      RegexUtils.isPhoneNumberValid(normalizePhone(value));

  /// Digits with `.` or `,` separators. This is not a phone number.
  static bool isNumber(String value) {
    final text = value.trim();
    return RegExp(r'^[0-9.,]+$').hasMatch(text) && RegExp(r'\d').hasMatch(text);
  }

  static String? required(String? value, {required String message}) {
    if ((value ?? '').trim().isEmpty) return message;
    return null;
  }

  static String? requiredField(
    String? value,
    String label,
    String Function(String field) localize,
  ) {
    return required(value, message: localize(label.toLowerCase()));
  }

  static String? requiredSelection<T>(T? value, {required String message}) {
    if (value == null) return message;
    return null;
  }

  static String? email(
    String? value, {
    bool isRequired = true,
    String? requiredMessage,
    required String invalidMessage,
  }) {
    return _formatted(
      value,
      isRequired: isRequired,
      requiredMessage: requiredMessage,
      invalidMessage: invalidMessage,
      isValid: isEmail,
    );
  }

  static String? phone(
    String? value, {
    bool isRequired = true,
    String? requiredMessage,
    required String invalidMessage,
  }) {
    return _formatted(
      value,
      isRequired: isRequired,
      requiredMessage: requiredMessage,
      invalidMessage: invalidMessage,
      isValid: isPhone,
    );
  }

  static String? number(
    String? value, {
    bool isRequired = true,
    String? requiredMessage,
    required String invalidMessage,
  }) {
    return _formatted(
      value,
      isRequired: isRequired,
      requiredMessage: requiredMessage,
      invalidMessage: invalidMessage,
      isValid: isNumber,
    );
  }

  static String? emailOrPhone(
    String? value, {
    required String requiredMessage,
    required String invalidMessage,
  }) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return requiredMessage;
    if (isEmail(text) || isPhone(text)) return null;
    return invalidMessage;
  }

  static String? _formatted(
    String? value, {
    required bool isRequired,
    required String? requiredMessage,
    required String invalidMessage,
    required bool Function(String value) isValid,
  }) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      if (!isRequired) return null;
      return requiredMessage;
    }
    if (!isValid(text)) return invalidMessage;
    return null;
  }

  static String? password(
    String? value, {
    required String requiredMessage,
    required String invalidMessage,
  }) {
    final text = value ?? '';
    if (text.isEmpty) return requiredMessage;
    if (!isStrongPassword(text)) return invalidMessage;
    return null;
  }

  static String? confirmPassword({
    required String password,
    required String? confirm,
    required String requiredMessage,
    required String mismatchMessage,
  }) {
    final text = confirm ?? '';
    if (text.isEmpty) return requiredMessage;
    if (text != password) return mismatchMessage;
    return null;
  }

  static String? positiveAmount(String? value, {required String message}) {
    if (AppCurrencyFormatter.parseCurrency(value ?? '') <= 0) return message;
    return null;
  }

  static String? currencyInput(
    String? value, {
    required bool required,
    required String requiredMessage,
  }) {
    final text = (value ?? '').trim();
    if (text.isEmpty || AppCurrencyFormatter.formatInput(text).isEmpty) {
      if (!required) return null;
      return requiredMessage;
    }
    return null;
  }

  static String? positiveCurrency(
    String? value, {
    required String requiredMessage,
    required String notPositiveMessage,
  }) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return requiredMessage;
    if (AppCurrencyFormatter.parseCurrency(text) <= 0) {
      return notPositiveMessage;
    }
    return null;
  }

  static String? positiveDecimal(
    String? value, {
    required String requiredMessage,
    required String invalidMessage,
    required String notPositiveMessage,
  }) {
    final missing = required(value, message: requiredMessage);
    if (missing != null) return missing;
    final parsed = AppCurrencyFormatter.tryParseDecimal(value ?? '');
    if (parsed == null) return invalidMessage;
    if (parsed <= 0) return notPositiveMessage;
    return null;
  }

  static String? parsedNumber(
    String? value, {
    required bool required,
    required String requiredMessage,
    required String invalidMessage,
    required num? Function(String value) parse,
  }) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      if (!required) return null;
      return requiredMessage;
    }
    if (parse(text) == null) return invalidMessage;
    return null;
  }

  static String? discount({
    required String? value,
    required bool percentage,
    required String invalidMessage,
    required String rangeMessage,
  }) {
    final discount = (value ?? '').trim();
    if (discount.isEmpty) return null;
    final parsed = percentage
        ? AppCurrencyFormatter.tryParseDecimal(discount)
        : AppCurrencyFormatter.parseCurrency(discount);
    if (parsed == null) return invalidMessage;
    if (percentage && (parsed < 0 || parsed > 100)) return rangeMessage;
    return null;
  }

  static String? requiredWithSibling({
    required String? value,
    required String? sibling,
    required String message,
  }) {
    if ((value ?? '').trim().isEmpty && (sibling ?? '').trim().isEmpty) {
      return null;
    }
    return required(value, message: message);
  }

  static bool isBeforeDay(DateTime value, DateTime other) {
    return DateTime(
      value.year,
      value.month,
      value.day,
    ).isBefore(DateTime(other.year, other.month, other.day));
  }
}
