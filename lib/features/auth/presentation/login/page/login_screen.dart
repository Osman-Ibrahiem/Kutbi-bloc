import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/generated/l10n.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../../core/widgets/app_snackbar.dart';
import '../../../domain/usecases/login/login_use_case.dart';
import '../controller/login_controller.dart';
import '../state/login_state.dart';
import '../widgets/login_screen_body.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginController>(
      create: (context) => LoginController(
        loginUseCase: context.read<LoginUseCase>(),
        analytics: context.read<AnalyticsService>(),
      ),
      child: BlocListener<LoginController, LoginState>(
        listener: _handleStateChange,
        child: const Scaffold(body: LoginScreenBody()),
      ),
    );
  }

  void _handleStateChange(BuildContext context, LoginState state) {
    if (state is Success) {
      debugPrint('User: ${state.user.toJson()}');
      AppSnackBar.showSuccess(context, S.of(context).success_login);
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.booksList,
          (route) => false,
        );
      }
    } else if (state is Failure) {
      AppSnackBar.showError(context, state.message);
    }
  }
}
