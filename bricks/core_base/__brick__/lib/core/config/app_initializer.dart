import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di.dart';
import '../../presentations/widgets/app_loading.dart';

class AppInitializer {
  const AppInitializer._();

  static bool _initialized = false;
  static AppEnvironment? _environment;

  static Future<AppEnvironment> initialize(String environment) async {
    if (_initialized) return _environment ?? AppEnvironment.current;

    AppDebugLogger.init();
    Bloc.observer = const AppBlocObserver();
    _environment = await AppEnvironment.load(environment);
    await DependencyInjection.init();
    WidgetUtils.configLoading(
      const SizedBox.shrink(),
      defaultIndicator: const AppLoading(size: 28, color: Colors.white),
    );
    _initialized = true;
    return _environment!;
  }
}
