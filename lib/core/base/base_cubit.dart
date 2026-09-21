import 'package:flutter_bloc/flutter_bloc.dart';

import '../error/failures.dart';
import 'usecase.dart';

abstract class BaseCubit<S> extends Cubit<S> {
  BaseCubit(super.initialState);

  @override
  void emit(S state) {
    if (isClosed) return;
    super.emit(state);
  }

  Future<void> callApi<D, P>({
    required UseCase<D, P> useCase,
    P? param,
    required Future<void> Function(D data) onSuccess,
    required void Function(Failure failure) onFailure,
  }) async {
    final effectiveParam = param ?? const NoParams() as P;
    final result = await useCase.call(effectiveParam);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (!isClosed) onFailure(failure);
      },
      onSuccess,
    );
  }
}
