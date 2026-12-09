part of '../core.dart';

class Utils {
  static AppLocalizations languageOf(BuildContext context) {
    return AppLocalizations.of(context)!;
  }

  static bool isNullOrEmpty(dynamic object) {
    if (object == null) {
      return true;
    }
    if (object is String &&
        (object.isEmpty || (object.isNotEmpty && object.trim() == ""))) {
      return true;
    }
    if (object is List && object.isEmpty) {
      return true;
    }
    if (object is bool && object == false) {
      return true;
    }
    return false;
  }

  //count noti on home screen
  static String getCountNotify(int count) {
    if (count < 100) {
      return "$count";
    }
    return "99+";
  }

  static void dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
