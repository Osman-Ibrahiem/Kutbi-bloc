import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/generated/assets.gen.dart';
import '../../../../../core/generated/l10n.dart';
import '../../../../../core/widgets/input_field.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../controller/register_controller.dart';
import '../state/register_state.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterController, RegisterState>(builder: _build);
  }

  Widget _build(BuildContext context, RegisterState state) {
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
          const SizedBox(height: 24),

          InputField.name(
            controller: _nameController,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
          ),
          const SizedBox(height: 12),

          InputField.email(
            controller: _emailController,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
          ),
          const SizedBox(height: 12),

          InputField.password(
            controller: _passwordController,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
          ),
          const SizedBox(height: 12),

          InputField.password(
            matchWithController: _passwordController,
            textInputAction: TextInputAction.done,
            hintText: S.of(context).confirmPassword,
            enabled: !isLoading,
            onFieldSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 20),

          PrimaryButton.text(
            text: S.of(context).btnRegister,
            isLoading: isLoading,
            enabled: !isLoading,
            onPressed: _submit,
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    context.read<RegisterController>().reset();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    await context.read<RegisterController>().register(
      name: name,
      email: email,
      password: password,
    );
  }
}
