import 'dart:io';

import 'package:core/core.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
GetIt configureDependencies(GetIt instance) => instance.init();

/// Application dependency composition.
///
/// Core infrastructure lives in `core/lib/di.dart` (`Di().init()`). Platform
/// device info is registered conditionally by OS, while app-level services,
/// Retrofit APIs, data sources, repositories, and use cases are generated into
/// `lib/di.config.dart` by `injectable_generator`.
final class DependencyInjection {
  DependencyInjection._();

  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    await Di().init();
    await _registerPlatformInfo();
    configureDependencies(getIt);

    _initialized = true;
  }

  static Future<void> _registerPlatformInfo() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    if (Platform.isAndroid && !getIt.isRegistered<AndroidDeviceInfo>()) {
      final androidDeviceInfo = await deviceInfoPlugin.androidInfo;
      getIt.registerSingleton<AndroidDeviceInfo>(androidDeviceInfo);
      return;
    }

    if (Platform.isIOS && !getIt.isRegistered<IosDeviceInfo>()) {
      final iosDeviceInfo = await deviceInfoPlugin.iosInfo;
      getIt.registerSingleton<IosDeviceInfo>(iosDeviceInfo);
    }
  }
}
