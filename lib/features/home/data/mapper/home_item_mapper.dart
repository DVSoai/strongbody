import '../../domain/entities/home_item_entity.dart';
import '../models/response/home_item_dto.dart';

class HomeItemMapper {
  HomeItemMapper._();

  static HomeItemEntity toEntity(HomeItemDTO? dto) {
    if (dto == null) {
      return const HomeItemEntity(id: '', title: '', description: '');
    }
    return HomeItemEntity(
      id: dto.id ?? '',
      title: dto.title ?? '',
      description: dto.description ?? '',
    );
  }
}
