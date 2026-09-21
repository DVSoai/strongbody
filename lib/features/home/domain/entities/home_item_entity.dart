import 'package:equatable/equatable.dart';

class HomeItemEntity extends Equatable {
  final String id;
  final String title;
  final String description;

  const HomeItemEntity({
    required this.id,
    required this.title,
    required this.description,
  });

  HomeItemEntity copyWith({String? id, String? title, String? description}) {
    return HomeItemEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => [id, title, description];
}
