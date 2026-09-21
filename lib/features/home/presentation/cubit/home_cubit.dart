import '../../../../common/enums/view_status.dart';
import '../../../../core/base/base_cubit.dart';
import '../../../../core/base/usecase.dart';
import '../../../../core/error/failures.dart';
import '../../domain/usecases/get_home_items_usecase.dart';
import 'home_state.dart';

class HomeCubit extends BaseCubit<HomeState> {
  final GetHomeItemsUseCase _getHomeItemsUseCase;

  HomeCubit(this._getHomeItemsUseCase) : super(const HomeState());

  Future<void> loadHomeItems() async {
    emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));

    await callApi(
      useCase: _getHomeItemsUseCase,
      param: const NoParams(),
      onSuccess: (items) async {
        emit(state.copyWith(
          status: items.isEmpty ? ViewStatus.empty : ViewStatus.success,
          items: items,
        ));
      },
      onFailure: (failure) {
        emit(state.copyWith(status: ViewStatus.failure, errorMessage: failure.errorMessage));
      },
    );
  }
}
