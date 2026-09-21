import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/response/home_item_dto.dart';

part 'home_api_service.g.dart';

@RestApi()
abstract class HomeApiService {
  factory HomeApiService(Dio dio, {String? baseUrl}) = _HomeApiService;

  @GET('/home/items')
  Future<List<HomeItemDTO>> getHomeItems();
}
