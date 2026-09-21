import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../constants/app_constants.dart';
import '../../../shared/services/local_storage_service.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  final LocalStorageService _localStorageService;

  AuthInterceptor(this._localStorageService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _localStorageService.getString(StorageKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
