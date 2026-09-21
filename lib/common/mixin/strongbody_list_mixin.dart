import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class IStrongBodyListState<T> {
  List<T> get items;

  bool get hasReachedMax;
}

/// Shared pagination logic for any cubit backing a paginated list, matching
/// tendoo's `TendooListMixin` (`ITendooListState`/`TendooListMixin`), but
/// wired to [EasyRefreshController] instead of pull_to_refresh's
/// `RefreshController`, per this base's [StrongBodyListView] convention.
mixin StrongBodyListMixin<T, S extends IStrongBodyListState<T>> on Cubit<S> {
  final EasyRefreshController refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  int page = 1;
  int pageSize = 50;

  Future<List<T>> fetchData(int page);

  Future<void> handleRefresh({
    required S Function() loadingStateBuilder,
    required S Function(List<T> items, bool hasReachedMax) successStateBuilder,
    required S Function(String error) errorStateBuilder,
  }) async {
    emit(loadingStateBuilder());
    try {
      page = 1;
      final newItems = await fetchData(page);
      final bool reachedMax = newItems.length < pageSize;
      emit(successStateBuilder(newItems, reachedMax));

      refreshController.finishRefresh();
      refreshController.resetFooter();
    } catch (e) {
      emit(errorStateBuilder(e.toString()));
      refreshController.finishRefresh(IndicatorResult.fail);
    }
  }

  Future<void> handleLoadMore({
    required S Function(List<T> allItems, bool hasReachedMax) successStateBuilder,
    required S Function(String error) errorStateBuilder,
  }) async {
    if (state.hasReachedMax) {
      refreshController.finishLoad(IndicatorResult.noMore);
      return;
    }
    try {
      page++;
      final newItems = await fetchData(page);
      final bool reachedMax = newItems.length < pageSize;

      final updatedItems = List.of(state.items)..addAll(newItems);
      emit(successStateBuilder(updatedItems, reachedMax));

      refreshController.finishLoad(reachedMax ? IndicatorResult.noMore : IndicatorResult.success);
    } catch (e) {
      emit(errorStateBuilder(e.toString()));
      refreshController.finishLoad(IndicatorResult.fail);
    }
  }

  @override
  Future<void> close() {
    refreshController.dispose();
    return super.close();
  }
}
