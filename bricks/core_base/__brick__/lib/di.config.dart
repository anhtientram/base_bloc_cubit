// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:core/core.dart' as _i494;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'core/config/authenticated_app_base_repo.dart' as _i413;
import 'core/di/app_di_module.dart' as _i80;
import 'core/di/remote_api_module.dart' as _i337;
import 'data/data_source/local/me_local_data_source.dart' as _i969;
import 'data/data_source/remote/sample/sample_api.dart' as _i939;
import 'data/data_source/remote/sample/sample_remote_data_source.dart' as _i745;
import 'data/repositories/sample/sample_demo_repository.dart' as _i773;
import 'data/repositories/sample/sample_repository_impl.dart' as _i674;
import 'domains/repositories/sample/sample_repository.dart' as _i1052;
import 'domains/usecases/sample/create_sample_item_usecase.dart' as _i630;
import 'domains/usecases/sample/get_sample_items_usecase.dart' as _i18;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appDiModule = _$AppDiModule();
    final remoteApiModule = _$RemoteApiModule();
    gh.singleton<_i494.AppEnvironment>(() => appDiModule.appEnvironment);
    gh.lazySingleton<_i969.AuthLocalDataSource>(
      () => _i969.AuthLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i494.AppBaseRepo>(() => _i413.AuthenticatedAppBaseRepo());
    gh.lazySingleton<_i1052.SampleRepository>(
      () => _i773.SampleDemoRepository(),
    );
    gh.lazySingleton<_i630.CreateSampleItemUseCase>(
      () => _i630.CreateSampleItemUseCase(gh<_i1052.SampleRepository>()),
    );
    gh.lazySingleton<_i18.GetSampleItemsUseCase>(
      () => _i18.GetSampleItemsUseCase(gh<_i1052.SampleRepository>()),
    );
    gh.lazySingleton<_i361.Dio>(() => appDiModule.dio(gh<_i494.AppBaseRepo>()));
    gh.lazySingleton<_i939.SampleApi>(
      () => remoteApiModule.sampleApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i745.SampleRemoteDataSource>(
      () => _i745.SampleRemoteDataSource(gh<_i939.SampleApi>()),
    );
    gh.lazySingleton<_i674.SampleRepositoryImpl>(
      () => _i674.SampleRepositoryImpl(gh<_i745.SampleRemoteDataSource>()),
    );
    return this;
  }
}

class _$AppDiModule extends _i80.AppDiModule {}

class _$RemoteApiModule extends _i337.RemoteApiModule {}
