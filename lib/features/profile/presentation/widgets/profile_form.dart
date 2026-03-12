import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/generated/assets.gen.dart';
import '../../../../core/generated/l10n.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/input_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/secondary_button.dart';
import '../controller/user_controller.dart';
import '../state/profile_state.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final user = context.read<UserController>().state.user;
    if (user != null) {
      _nameController.text = user.name ?? '';
      _emailController.text = user.email ?? '';
      _nameController.selection = TextSelection.fromPosition(
        TextPosition(offset: _nameController.text.length),
      );
      _emailController.selection = TextSelection.fromPosition(
        TextPosition(offset: _emailController.text.length),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserController, ProfileState>(
      listener: (BuildContext context, ProfileState state) {
        if (state.user != null && !state.isUpdating) {
          if (_nameController.text != state.user?.name) {
            _nameController.text = state.user?.name ?? '';
            _nameController.selection = TextSelection.fromPosition(
              TextPosition(offset: _nameController.text.length),
            );
            _emailController.text = state.user?.email ?? '';
            _emailController.selection = TextSelection.fromPosition(
              TextPosition(offset: _emailController.text.length),
            );
          }
        }
      },
      builder: _build,
    );
  }

  Widget _build(BuildContext context, ProfileState state) {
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
            textInputAction: TextInputAction.done,
            enabled: !state.isUpdating && !state.isDeleting,
          ),
          const SizedBox(height: 12),

          InputField.email(controller: _emailController, enabled: false),
          const SizedBox(height: 20),

          PrimaryButton.text(
            text: S.of(context).btnUpdate,
            isLoading: state.isUpdating,
            enabled: !state.isUpdating && !state.isDeleting,
            onPressed: _updateProfile,
          ),

          const SizedBox(height: 12),
          PrimaryButton.text(
            text: S.of(context).btnDeleteAccount,
            backgroundColor: AppColors.red,
            foregroundColor: Colors.white,
            isLoading: state.isDeleting,
            enabled: !state.isUpdating && !state.isDeleting,
            onPressed: _confirmDelete,
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Future<void> _updateProfile() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await context.read<UserController>().updateUser(
      newName: _nameController.text.trim(),
    );
  }

  void _confirmDelete() {
    FocusScope.of(context).unfocus();
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(S.of(ctx).title_dialog_delete_account),
          content: Text(S.of(ctx).content_dialog_delete_account),
          actions: [
            SecondaryButton.text(
              text: S.of(ctx).btnCancel,
              onPressed: () => Navigator.pop(ctx),
            ),

            PrimaryButton.text(
              text: S.of(ctx).btnDelete,
              backgroundColor: AppColors.red,
              foregroundColor: Colors.white,
              onPressed: () async {
                Navigator.pop(ctx);
                await _deleteAccount();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteAccount() async {
    await context.read<UserController>().deleteAccount();
  }
}
