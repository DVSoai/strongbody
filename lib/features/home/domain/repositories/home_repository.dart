import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/home_item_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeItemEntity>>> getHomeItems();
}
