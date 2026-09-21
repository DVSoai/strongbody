import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/base/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/home_item_entity.dart';
import '../repositories/home_repository.dart';

@injectable
class GetHomeItemsUseCase implements UseCase<List<HomeItemEntity>, NoParams> {
  final HomeRepository _repository;

  GetHomeItemsUseCase(this._repository);

  @override
  Future<Either<Failure, List<HomeItemEntity>>> call(NoParams params) {
    return _repository.getHomeItems();
  }
}
