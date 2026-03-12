import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/generated/assets.gen.dart';
import '../../../../../core/generated/l10n.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/input_field.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../../../../../core/widgets/secondary_button.dart';
import '../controller/login_controller.dart';
import '../state/login_state.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginController, LoginState>(builder: _build);
  }

  Widget _build(BuildContext context, LoginState state) {
    final isLoading = state is Loading;
    final theme = Theme.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Assets.images.appLogo.image(
            width: 64,
            height: 64,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 12),

          Text(
            S.of(context).welcomeBack,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),

          InputField.email(
            controller: _emailController,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
          ),
          const SizedBox(height: 12),

          InputField.password(
            controller: _passwordController,
            textInputAction: TextInputAction.done,
            enabled: !isLoading,
            onFieldSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 20),

          PrimaryButton.text(
            text: S.of(context).btnLogin,
            isLoading: isLoading,
            enabled: !isLoading,
            onPressed: _submit,
          ),

          const SizedBox(height: 12),
          SecondaryButton(
            enabled: !isLoading,
            child: Text.rich(
              TextSpan(
                text: S.of(context).donotHaveAccount,
                style: TextStyle(color: AppColors.grey),
                children: [
                  TextSpan(
                    text: S.of(context).createAccount,
                    style: TextStyle(color: AppColors.primary),
                  ),
                ],
              ),
            ),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.register);
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    context.read<LoginController>().reset();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    await context.read<LoginController>().login(
      email: email,
      password: password,
    );
  }
}
