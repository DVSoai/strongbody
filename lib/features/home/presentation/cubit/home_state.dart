import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/enums/view_status.dart';
import '../../domain/entities/home_item_entity.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(ViewStatus.initial) ViewStatus status,
    @Default([]) List<HomeItemEntity> items,
    String? errorMessage,
  }) = _HomeState;
}
