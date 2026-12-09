import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../../models/local/authenticator/cached_auth_user_dto.dart';
import '../../models/local/authenticator/cached_login_user_dto.dart';
import '../../models/local/authenticator/saved_credentials_dto.dart';
import 'app_session.dart';

abstract class AuthLocalDataSource {
  Future<bool> checkTokenLoginUser();
  Future<void> cacheUser(CachedAuthUserDto? user);
  Future<CachedAuthUserDto?> getCachedUser();
  Future<void> cacheLoginUser(CachedLoginUserDto? user);
  Future<CachedLoginUserDto?> getCachedLoginUser();
  Future<void> clearCachedUser();
  Future<void> softLogoutClear();
  Future<void> saveLoginIdentifier(String identifier);
  Future<String?> getLoginIdentifier();
  Future<void> saveToken(
    String accessToken,
    int? expiresInMinutes,
    String refreshToken,
  );
  Future<void> saveRememberCredentials(String phone, String password);
  Future<void> clearRememberCredentials();
  Future<SavedCredentialsDto> getSavedCredentials();
  Future<void> savePasswordForBiometric(String password);
  Future<String?> getPasswordForBiometric();
  Future<void> setBiometricLoginEnabled(bool enabled);
  bool isBiometricLoginEnabled();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _rememberKey = 'shouldRememberMe';
  static const _rememberedPhoneKey = 'rememberedPhone';
  static const _loginIdentifierKey = 'loginIdentifier';
  static const _cachedUserKey = 'cachedUser';
  static const _cachedLoginUserKey = 'cachedLoginUser';
  static const _biometricLoginKey = 'is_biometric_login';

  @override
  Future<bool> checkTokenLoginUser() async {
    final token = await AppSecureStorage.getToken();
    final accessToken = token?.accessToken?.trim();
    if (accessToken == null || accessToken.isEmpty) return false;

    final cachedLoginUser = await getCachedLoginUser();
    final expires = DateTime.tryParse(cachedLoginUser?.expires ?? '');
    if (expires != null && !expires.isAfter(DateTime.now().toUtc())) {
      await AppSecureStorage.resetToken();
      return false;
    }

    return true;
  }

  @override
  Future<void> cacheUser(CachedAuthUserDto? user) async {
    if (user == null) return;

    await AppSP.storeItem(_cachedUserKey, user.toJson());
    await AppSP.set('meCachedAt', DateTime.now().millisecondsSinceEpoch);
  }

  @override
  Future<CachedAuthUserDto?> getCachedUser() async {
    final value = await AppSP.retrieveItem(_cachedUserKey);
    if (value is! Map) return null;

    return CachedAuthUserDto.fromJson(Map<String, dynamic>.from(value));
  }

  @override
  Future<void> cacheLoginUser(CachedLoginUserDto? user) async {
    if (user == null) return;

    await AppSP.storeItem(_cachedLoginUserKey, user.toJson());
    await AppSecureStorage.setToken(
      TokenData(accessToken: user.accessToken, tokenType: user.tokenType),
    );
  }

  @override
  Future<CachedLoginUserDto?> getCachedLoginUser() async {
    final value = await AppSP.retrieveItem(_cachedLoginUserKey);
    if (value is! Map) return null;

    return CachedLoginUserDto.fromJson(Map<String, dynamic>.from(value));
  }

  @override
  Future<void> clearCachedUser() async {
    AppSession().clearAuthSession();
    await AppSecureStorage.resetToken();
    await AppSP.deleteItem(_cachedUserKey);
    await AppSP.deleteItem(_cachedLoginUserKey);
    await AppSP.remove('meCachedAt');
  }

  @override
  Future<void> softLogoutClear() async {
    AppSession().clearAuthSession();
    final tokenData = await AppSecureStorage.getToken();
    if (tokenData != null) {
      await AppSecureStorage.setToken(
        TokenData(
          accessToken: '',
          refreshToken: tokenData.refreshToken,
          expiresIn: tokenData.expiresIn,
        ),
      );
    }
    await AppSP.deleteItem(_cachedUserKey);
    await AppSP.deleteItem(_cachedLoginUserKey);
    await AppSP.remove('meCachedAt');
  }

  @override
  Future<void> saveLoginIdentifier(String identifier) async {
    final value = identifier.trim();
    if (value.isEmpty) return;
    await AppSP.set(_loginIdentifierKey, value);
  }

  @override
  Future<String?> getLoginIdentifier() async {
    final value = AppSP.get<String>(_loginIdentifierKey)?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  @override
  Future<void> saveToken(
    String accessToken,
    int? expiresInMinutes,
    String refreshToken,
  ) async {
    await AppSecureStorage.setToken(
      TokenData(
        accessToken: accessToken,
        expiresIn: expiresInMinutes,
        refreshToken: refreshToken,
      ),
    );
  }

  @override
  Future<void> saveRememberCredentials(String phone, String password) async {
    await AppSP.set(_rememberKey, true);
    await AppSP.set(_rememberedPhoneKey, phone);
    await AppSecureStorage.setSavedPassword(password);
  }

  @override
  Future<void> clearRememberCredentials() async {
    await AppSP.remove(_rememberKey);
    await AppSP.remove(_rememberedPhoneKey);
    await AppSecureStorage.clearSavedPassword();
  }

  @override
  Future<SavedCredentialsDto> getSavedCredentials() async {
    final rememberMe = AppSP.get<bool>(_rememberKey) ?? false;
    if (!rememberMe) {
      return const SavedCredentialsDto(rememberMe: false, username: '');
    }

    final phone = AppSP.get<String>(_rememberedPhoneKey) ?? '';
    final password = await AppSecureStorage.getSavedPassword();
    return SavedCredentialsDto(
      rememberMe: true,
      username: phone,
      password: password,
    );
  }

  @override
  Future<void> savePasswordForBiometric(String password) async {
    if (password.isEmpty) return;
    await AppSecureStorage.setSavedPassword(password);
  }

  @override
  Future<String?> getPasswordForBiometric() {
    return AppSecureStorage.getSavedPassword();
  }

  @override
  Future<void> setBiometricLoginEnabled(bool enabled) {
    return AppSP.set(_biometricLoginKey, enabled);
  }

  @override
  bool isBiometricLoginEnabled() {
    return AppSP.get<bool>(_biometricLoginKey) ?? false;
  }
}
