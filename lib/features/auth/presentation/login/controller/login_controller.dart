import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../../core/utils/api_exception.dart';
import '../../../domain/usecases/login/login_use_case.dart';
import '../state/login_state.dart';

class LoginController extends Cubit<LoginState> {
  late final LoginUseCase _loginUseCase;
  late final AnalyticsService _analytics;

  LoginController({
    required LoginUseCase loginUseCase,
    required AnalyticsService analytics,
  }) : super(Initial()) {
    _loginUseCase = loginUseCase;
    _analytics = analytics;
  }

  Future<void> login({required String email, required String password}) async {
    emit(Loading());

    try {
      final user = await _loginUseCase(email: email, password: password);
      await _logLoginSuccess(user.id);
      emit(Success(user));
    } on ApiException catch (e) {
      emit(Failure(e.toString()));
    }
  }

  Future<void> _logLoginSuccess(String? userId) async {
    if (userId == null) return;
    await _analytics.setUserId(userId);
    await _analytics.logEvent(
      'login_success',
      parameters: {'method': 'email_password'},
    );
  }

  void reset() => emit(Initial());
}
