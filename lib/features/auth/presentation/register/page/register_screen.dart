import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/generated/l10n.dart';
import '../../../../../core/widgets/app_snackbar.dart';
import '../../../domain/usecases/register/register_use_case.dart';
import '../controller/register_controller.dart';
import '../state/register_state.dart';
import '../widgets/register_screen_body.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegisterController>(
      create: (context) =>
          RegisterController(registerUseCase: context.read<RegisterUseCase>()),
      child: BlocListener<RegisterController, RegisterState>(
        listener: _handleStateChange,
        child: const Scaffold(body: RegisterScreenBody()),
      ),
    );
  }

  void _handleStateChange(BuildContext context, RegisterState state) {
    if (state is Success) {
      debugPrint('User: ${state.user.toJson()}');
      AppSnackBar.showSuccess(context, S.of(context).success_register);
      if (context.mounted && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    } else if (state is Failure) {
      AppSnackBar.showError(context, state.message);
    }
  }
}
