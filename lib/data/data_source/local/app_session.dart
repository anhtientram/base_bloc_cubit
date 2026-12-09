import 'package:core/core.dart';

final class AppSession {
  // Singleton
  static final AppSession _singleton = AppSession._internal();

  factory AppSession() {
    return _singleton;
  }

  AppSession._internal();

  // Properties
  String _currentLanguage = 'en';
  TokenData? _currentToken;
  // String? _imgEncToken;

  String get currentLanguage => _currentLanguage;
  TokenData? get currentToken => _currentToken;
  // String? get imgEncToken => _imgEncToken;

  // Methods
  void setLanguage(String language) => _currentLanguage = language;
  void setAuthToken(TokenData? token) => _currentToken = token;
  void clearAuthSession() => _currentToken = null;

  // void setImgEncToken(String? imgEncToken) {
  //   _imgEncToken = imgEncToken;
  // }
}
