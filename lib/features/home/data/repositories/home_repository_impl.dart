import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/home_item_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/remote/home_api_service.dart';
import '../mapper/home_item_mapper.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeApiService _apiService;

  HomeRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, List<HomeItemEntity>>> getHomeItems() async {
    try {
      final dtos = await _apiService.getHomeItems();
      return Right(dtos.map(HomeItemMapper.toEntity).toList());
    } catch (e) {
      return Left(ErrorMapper.map(e));
    }
  }
}
