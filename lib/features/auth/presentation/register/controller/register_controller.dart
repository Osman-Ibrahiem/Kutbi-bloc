import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/api_exception.dart';
import '../../../domain/usecases/register/register_use_case.dart';
import '../state/register_state.dart';

class RegisterController extends Cubit<RegisterState> {
  late final RegisterUseCase _registerUseCase;

  RegisterController({required RegisterUseCase registerUseCase})
    : super(Initial()) {
    _registerUseCase = registerUseCase;
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(Loading());

    try {
      final user = await _registerUseCase(
        name: name,
        email: email,
        password: password,
      );
      emit(Success(user));
    } on ApiException catch (e) {
      emit(Failure(e.toString()));
    }
  }

  void reset() => emit(Initial());
}
