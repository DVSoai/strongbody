import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_client.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/interceptors/unauthorized_interceptor.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences => SharedPreferences.getInstance();

  @lazySingleton
  DioClient dioClient(
    AuthInterceptor authInterceptor,
    UnauthorizedInterceptor unauthorizedInterceptor,
  ) =>
      DioClient.create(
        authInterceptor: authInterceptor,
        unauthorizedInterceptor: unauthorizedInterceptor,
      );
}
