import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/splash/is_logged_in_use_case.dart';
import '../state/splash_state.dart';

class SplashController extends Cubit<SplashState> {
  late final IsLoggedInUseCase _usecase;

  SplashController({required IsLoggedInUseCase isLoggedInUseCase})
    : super(Solid()) {
    _usecase = isLoggedInUseCase;
    Future.microtask(() => _startSplashSequence());
  }

  Future<void> _startSplashSequence() async {
    await Future.delayed(const Duration(milliseconds: 1500));

    emit(Gradient());

    await Future.delayed(const Duration(milliseconds: 2500));

    final isLoggedIn = _usecase();
    if (isLoggedIn) {
      emit(Authenticated());
    } else {
      emit(Unauthenticated());
    }
  }
}
