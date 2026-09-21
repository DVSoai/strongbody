import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../constants/app_constants.dart';
import '../../event_bus/app_event_bus.dart';
import '../../event_bus/app_events.dart';
import '../../../shared/services/local_storage_service.dart';

@lazySingleton
class UnauthorizedInterceptor extends Interceptor {
  final LocalStorageService _localStorageService;

  UnauthorizedInterceptor(this._localStorageService);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;
    if (statusCode == 401 || statusCode == 403) {
      _localStorageService.remove(StorageKeys.accessToken);
      _localStorageService.remove(StorageKeys.refreshToken);
      AppEventBus.instance.fire(const UserLoggedOutEvent());
    }
    handler.next(err);
  }
}
