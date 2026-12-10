import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/sample/sample_screen.dart';

part 'routes.g.dart';

abstract class AppRouteData extends GoRouteData {
  const AppRouteData();

  @override
  String get location;
}

@TypedGoRoute<SampleRoute>(path: '/')
class SampleRoute extends AppRouteData with $SampleRoute {
  const SampleRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SampleScreen();
}

final class _RouteConfig {
  static final GoRouter router = GoRouter(
    navigatorKey: AppNavigator.navigatorKey,
    initialLocation: const SampleRoute().location,
    routes: $appRoutes,
  );
}

final class AppNavigator {
  AppNavigator._();

  static final navigatorKey = GlobalKey<NavigatorState>();
  static final GoRouter router = _RouteConfig.router;
  static String get initialRoute => const SampleRoute().location;

  static void go(AppRouteData route) => router.go(route.location);

  static Future<T?> push<T extends Object?>(AppRouteData route) =>
      router.push<T>(route.location);

  static void replace(AppRouteData route) => router.replace(route.location);

  static void goNamed(String path, [Object? arguments]) =>
      router.go(path, extra: arguments);

  static Future<T?> pushNamed<T extends Object?>(
    String path, [
    Object? arguments,
  ]) => router.push<T>(path, extra: arguments);

  static void replaceNamed(String path, [Object? arguments]) =>
      router.replace(path, extra: arguments);

  static void pushAndRemoveUntil(AppRouteData route) => go(route);

  static bool canPop() => router.canPop();

  static void pop<T extends Object?>([T? result]) => router.pop<T>(result);

  static void safePop<T extends Object?>([T? result]) {
    if (canPop()) {
      pop<T>(result);
    } else {
      go(const SampleRoute());
    }
  }
}
