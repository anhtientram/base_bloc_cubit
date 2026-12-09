import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class AppDiModule {
  @singleton
  AppEnvironment get appEnvironment => AppEnvironment.current;

  @lazySingleton
  Dio dio(AppBaseRepo baseRepo) => baseRepo.client;
}
