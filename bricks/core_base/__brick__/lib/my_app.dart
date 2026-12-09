import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/themes/app_theme.dart';
import 'l10n/gen/l10n.dart';
import 'presentations/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({required this.environment, super.key});

  final AppEnvironment environment;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp.router(
        title: environment.appName,
        theme: AppTheme.lightTheme,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        routerConfig: AppNavigator.router,
        locale: const Locale('vi', 'VN'),
        builder: (context, child) {
          final easyLoadingChild = EasyLoading.init()(context, child);
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: AppSystemUi.overlayLight,
            child: MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1)),
              child: easyLoadingChild,
            ),
          );
        },
        localizationsDelegates: const [
          AppLocalization.delegate,
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalization.delegate.supportedLocales,
      ),
    );
  }
}
