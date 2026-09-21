import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final List<dynamic> properties;

  const Failure([this.properties = const <dynamic>[]]);

  @override
  List<Object?> get props => [properties];
}

class ServerFailure extends Failure {
  final List<String>? messages;

  const ServerFailure([this.messages, super.properties]);

  @override
  List<Object?> get props => [messages, ...super.props];
}

class CacheFailure extends Failure {
  const CacheFailure([super.properties]);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.properties]);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.properties]);
}

class ValidationFailure extends Failure {
  final String message;

  ValidationFailure(this.message) : super([message]);

  @override
  List<Object?> get props => [message];
}

extension FailureX on Failure {
  String get errorMessage {
    final failure = this;
    if (failure is ServerFailure && failure.messages?.isNotEmpty == true) {
      return failure.messages!.first;
    }
    if (failure is ValidationFailure) return failure.message;
    if (failure is NetworkFailure) return 'Không có kết nối mạng';
    if (failure is UnauthorizedFailure) return 'Phiên đăng nhập đã hết hạn';
    if (failure is CacheFailure) return 'Không tìm thấy dữ liệu trong bộ nhớ đệm';
    return 'Đã có lỗi xảy ra, vui lòng thử lại';
  }
}
