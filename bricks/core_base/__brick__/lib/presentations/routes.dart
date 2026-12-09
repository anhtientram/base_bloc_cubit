import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/sample/sample_screen.dart';

enum Routes {
  sample('/');

  const Routes(this.path);
  final String path;
}

final class _RouteConfig {
  static final GoRouter router = GoRouter(
    navigatorKey: AppNavigator.navigatorKey,
    initialLocation: Routes.sample.path,
    routes: [
      GoRoute(
        path: Routes.sample.path,
        builder: (_, _) => const SampleScreen(),
      ),
    ],
  );
}

final class AppNavigator {
  AppNavigator._();

  static final navigatorKey = GlobalKey<NavigatorState>();
  static final GoRouter router = _RouteConfig.router;
  static String get initialRoute => Routes.sample.path;

  static void go(Routes route, [Object? arguments]) =>
      router.go(route.path, extra: arguments);

  static Future<T?> push<T extends Object?>(
    Routes route, [
    Object? arguments,
  ]) => router.push<T>(route.path, extra: arguments);

  static void replace(Routes route, [Object? arguments]) =>
      router.replace(route.path, extra: arguments);

  static void goNamed(String path, [Object? arguments]) =>
      router.go(path, extra: arguments);

  static Future<T?> pushNamed<T extends Object?>(
    String path, [
    Object? arguments,
  ]) => router.push<T>(path, extra: arguments);

  static void replaceNamed(String path, [Object? arguments]) =>
      router.replace(path, extra: arguments);

  static void pushAndRemoveUntil(Routes route, [Object? arguments]) =>
      go(route, arguments);

  static bool canPop() => router.canPop();

  static void pop<T extends Object?>([T? result]) => router.pop<T>(result);

  static void safePop<T extends Object?>([T? result]) {
    if (canPop()) {
      pop<T>(result);
    } else {
      go(Routes.sample);
    }
  }
}
