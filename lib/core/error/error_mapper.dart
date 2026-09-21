import 'package:dio/dio.dart';

import 'failures.dart';

class ErrorMapper {
  const ErrorMapper._();

  static Failure map(Object error) {
    if (error is Failure) return error;

    if (error is DioException) {
      return _mapDioError(error);
    }

    return ServerFailure([error.toString()]);
  }

  static Failure _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 401 || statusCode == 403) {
          return const UnauthorizedFailure();
        }
        return ServerFailure([_extractMessage(error) ?? 'Lỗi máy chủ ($statusCode)']);
      case DioExceptionType.cancel:
        return const ServerFailure(['Yêu cầu đã bị hủy']);
      default:
        return ServerFailure([error.message ?? 'Đã có lỗi xảy ra']);
    }
  }

  static String? _extractMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map && data['message'] is String) {
      return data['message'] as String;
    }
    return null;
  }
}
