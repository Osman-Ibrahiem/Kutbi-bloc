import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/generated/l10n.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../auth/domain/usecases/login/logout_use_case.dart';
import '../../../auth/domain/usecases/splash/is_logged_in_use_case.dart';
import '../../domain/usecases/profile/delete_account_use_case.dart';
import '../../domain/usecases/profile/get_current_user_use_case.dart';
import '../../domain/usecases/profile/update_profile_use_case.dart';
import '../controller/user_controller.dart';
import '../state/profile_event.dart';
import '../state/profile_state.dart';
import '../widgets/profile_screen_body.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserController>(
      create: (context) => UserController(
        getCurrentUserUseCase: context.read<GetCurrentUserUseCase>(),
        updateProfileUseCase: context.read<UpdateProfileUseCase>(),
        isLoggedInUseCase: context.read<IsLoggedInUseCase>(),
        logoutUseCase: context.read<LogoutUseCase>(),
        deleteAccountUseCase: context.read<DeleteAccountUseCase>(),
        analytics: context.read<AnalyticsService>(),
      ),
      child: BlocListener<UserController, ProfileState>(
        listener: _handleStateChange,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              S.of(context).myAccount,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: false,
          ),
          body: const ProfileScreenBody(),
        ),
      ),
    );
  }

  void _handleStateChange(BuildContext context, ProfileState state) {
    final event = state.event;
    if (event == null) return;
    switch (event) {
      case ShowSnackBar():
        if (event.isError) {
          AppSnackBar.showError(context, event.message);
        } else {
          AppSnackBar.showSuccess(context, event.message);
        }
      case NavigateToLogin():
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.login,
          (route) => false,
        );
    }

    context.read<UserController>().clearEvent();
  }
}
