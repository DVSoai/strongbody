// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:strongbody/core/di/register_module.dart' as _i999;
import 'package:strongbody/core/network/dio_client.dart' as _i228;
import 'package:strongbody/core/network/interceptors/auth_interceptor.dart'
    as _i377;
import 'package:strongbody/core/network/interceptors/unauthorized_interceptor.dart'
    as _i813;
import 'package:strongbody/features/home/data/datasources/remote/home_api_service.dart'
    as _i1040;
import 'package:strongbody/features/home/data/home_module.dart' as _i926;
import 'package:strongbody/features/home/data/repositories/home_repository_impl.dart'
    as _i870;
import 'package:strongbody/features/home/domain/repositories/home_repository.dart'
    as _i783;
import 'package:strongbody/features/home/domain/usecases/get_home_items_usecase.dart'
    as _i1027;
import 'package:strongbody/shared/services/connectivity_service.dart' as _i765;
import 'package:strongbody/shared/services/local_storage_service.dart' as _i394;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    final homeModule = _$HomeModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i765.ConnectivityService>(
      () => _i765.ConnectivityService(),
    );
    gh.lazySingleton<_i394.LocalStorageService>(
      () => _i394.LocalStorageService(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i377.AuthInterceptor>(
      () => _i377.AuthInterceptor(gh<_i394.LocalStorageService>()),
    );
    gh.lazySingleton<_i813.UnauthorizedInterceptor>(
      () => _i813.UnauthorizedInterceptor(gh<_i394.LocalStorageService>()),
    );
    gh.lazySingleton<_i228.DioClient>(
      () => registerModule.dioClient(
        gh<_i377.AuthInterceptor>(),
        gh<_i813.UnauthorizedInterceptor>(),
      ),
    );
    gh.lazySingleton<_i1040.HomeApiService>(
      () => homeModule.homeApiService(gh<_i228.DioClient>()),
    );
    gh.lazySingleton<_i783.HomeRepository>(
      () => _i870.HomeRepositoryImpl(gh<_i1040.HomeApiService>()),
    );
    gh.factory<_i1027.GetHomeItemsUseCase>(
      () => _i1027.GetHomeItemsUseCase(gh<_i783.HomeRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i999.RegisterModule {}

class _$HomeModule extends _i926.HomeModule {}
