import 'package:json_annotation/json_annotation.dart';

part 'home_item_dto.g.dart';

@JsonSerializable()
class HomeItemDTO {
  final String? id;
  final String? title;
  final String? description;

  HomeItemDTO({this.id, this.title, this.description});

  factory HomeItemDTO.fromJson(Map<String, dynamic> json) => _$HomeItemDTOFromJson(json);

  Map<String, dynamic> toJson() => _$HomeItemDTOToJson(this);
}
