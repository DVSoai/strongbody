import 'package:injectable/injectable.dart';

import '../../../core/network/dio_client.dart';
import 'datasources/remote/home_api_service.dart';

@module
abstract class HomeModule {
  @lazySingleton
  HomeApiService homeApiService(DioClient dioClient) => HomeApiService(dioClient.dio);
}
