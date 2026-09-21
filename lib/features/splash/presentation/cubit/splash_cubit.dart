import '../../../../core/base/base_cubit.dart';
import 'splash_state.dart';

class SplashCubit extends BaseCubit<SplashState> {
  SplashCubit() : super(const SplashState.loading());

  Future<void> init() async {
    await Future.delayed(const Duration(seconds: 1));
    emit(const SplashState.navigateToHome());
  }
}
