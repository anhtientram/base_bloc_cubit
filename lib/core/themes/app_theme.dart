import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_text_style.dart';

class AppTheme {
  static const Color _primary = AppColors.primary;
  static const Color _primaryLight = AppColors.primaryLight;
  static const Color _onPrimary = AppColors.onPrimary;
  static const Color _surface = AppColors.surface;
  static const Color _surfaceVariant = AppColors.surfaceMuted;
  static const Color _onSurface = AppColors.textPrimary;
  static const Color _error = AppColors.error;
  static const Color _onError = AppColors.secondaryDark;
  static const Color _hint = AppColors.textSecondary;
  static const Color _border = AppColors.border;
  static const Color _tabActive = AppColors.secondary;

  static ThemeData get lightTheme {
    final text = AppTextStyle();

    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      fontFamily: text.bodyBase.fontFamily,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: _primary,
        onPrimary: _onPrimary,
        primaryContainer: AppColors.primaryLight,
        onPrimaryContainer: AppColors.primaryDark,
        secondary: AppColors.secondary,
        onSecondary: _onPrimary,
        secondaryContainer: AppColors.secondaryLight,
        onSecondaryContainer: AppColors.secondaryDark,
        surface: _surface,
        onSurface: _onSurface,
        surfaceContainerHighest: AppColors.surfaceMuted,
        error: _error,
        onError: _onError,
      ),
      scaffoldBackgroundColor: _surface,
      hintColor: _hint,
      dividerColor: Colors.transparent,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      textTheme: TextTheme(
        displayLarge: text.heading5XL,
        displayMedium: text.heading4XL,
        displaySmall: text.heading3XL,
        headlineLarge: text.heading2XL,
        headlineMedium: text.headingXL,
        headlineSmall: text.headingLG,
        titleLarge: text.headingMD,
        titleMedium: text.headingSM,
        titleSmall: text.headingXS,
        bodyLarge: text.bodyBase,
        bodyMedium: text.bodySM,
        bodySmall: text.bodyXS,
        labelLarge: text.allCaps,
        labelMedium: text.allCaps,
        labelSmall: text.allCaps,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: _primary,
        selectionColor: _primaryLight,
        selectionHandleColor: _primary,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: _primary,
        foregroundColor: _onPrimary,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: _onPrimary),
        actionsIconTheme: const IconThemeData(color: _onPrimary),
        titleTextStyle: text.headingLG.copyWith(color: _onPrimary),
        systemOverlayStyle: AppSystemUi.overlayDark,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceVariant,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s16.w,
          vertical: AppSpacing.s14.h,
        ),
        hintStyle: text.bodyBase.copyWith(color: AppColors.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
          borderSide: const BorderSide(color: _border, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
          borderSide: const BorderSide(color: _border, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
          borderSide: const BorderSide(color: _primaryLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
          borderSide: const BorderSide(color: _error, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
          borderSide: const BorderSide(color: _error, width: 2),
        ),
        errorStyle: text.bodyXS.copyWith(color: _error),
        errorMaxLines: 2,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const Color(0xFFE0E0E0);
            }
            return _primary;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const Color(0xFFAAAAAA);
            }
            return _onPrimary;
          }),
          overlayColor: WidgetStateProperty.all(
            _onPrimary.withValues(alpha: 0.08),
          ),
          elevation: WidgetStateProperty.all(0),
          shadowColor: WidgetStateProperty.all(Colors.transparent),
          padding: WidgetStateProperty.all(
            EdgeInsets.symmetric(
              horizontal: AppSpacing.s24.w,
              vertical: AppSpacing.s14.h,
            ),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
            ),
          ),
          textStyle: WidgetStateProperty.all(text.bodySM),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(Colors.transparent),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const Color(0xFFAAAAAA);
            }
            return _primary;
          }),
          overlayColor: WidgetStateProperty.all(
            _primary.withValues(alpha: 0.06),
          ),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const BorderSide(color: Color(0xFFE0E0E0), width: 1.5);
            }
            return const BorderSide(color: _primary, width: 1.5);
          }),
          padding: WidgetStateProperty.all(
            EdgeInsets.symmetric(
              horizontal: AppSpacing.s24.w,
              vertical: AppSpacing.s14.h,
            ),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.radiusxxl),
            ),
          ),
          textStyle: WidgetStateProperty.all(text.bodySM),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const Color(0xFFAAAAAA);
            }
            return _primary;
          }),
          overlayColor: WidgetStateProperty.all(
            _primary.withValues(alpha: 0.06),
          ),
          textStyle: WidgetStateProperty.all(text.bodySM),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _primary,
        foregroundColor: _onPrimary,
        elevation: 2,
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(
        color: _surface,
        elevation: 0,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _surface,
        selectedItemColor: _primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: text.bodyXS,
        unselectedLabelStyle: text.bodyXS,
        showUnselectedLabels: true,
        elevation: 8,
      ),
      tabBarTheme: TabBarThemeData(
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: _tabActive, width: 2),
        ),
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: _tabActive,
        unselectedLabelColor: AppColors.textSecondary,
        labelStyle: text.bodySM,
        unselectedLabelStyle: text.bodySM,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.primaryDark,
        contentTextStyle: text.bodySM.copyWith(color: _onPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiuslg),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.radiusxl),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      cupertinoOverrideTheme: const CupertinoThemeData(primaryColor: _primary),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}

/// Status-bar / navigation-bar styles for light vs dark screen backgrounds.
///
/// Most screens use a light [AppColors.surface] scaffold. Without an explicit
/// overlay, iOS/Android may keep light status-bar icons (from [AppBarTheme]),
/// which blend into the light background and make clock/battery unreadable.
class AppSystemUi {
  AppSystemUi._();

  /// Light app background → dark status-bar icons (clock, battery, signal).
  static const SystemUiOverlayStyle overlayLight = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.surface,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  /// Dark / primary app bar background → light status-bar icons.
  static const SystemUiOverlayStyle overlayDark = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: AppColors.surface,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  /// Full-screen black surfaces (camera and image preview) need light device
  /// bar icons so the clock, signal, and battery remain readable.
  static const SystemUiOverlayStyle overlayBlack = SystemUiOverlayStyle(
    statusBarColor: Colors.black,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  /// Splash background → light status-bar and navigation-bar icons.
  static const SystemUiOverlayStyle overlaySplash = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: AppColors.splashBackground,
    systemNavigationBarIconBrightness: Brightness.light,
  );
}
