import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../../core/generated/l10n.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../auth/domain/usecases/login/logout_use_case.dart';
import '../../../../auth/domain/usecases/splash/is_logged_in_use_case.dart';
import '../../../../profile/domain/usecases/profile/delete_account_use_case.dart';
import '../../../../profile/domain/usecases/profile/get_current_user_use_case.dart';
import '../../../../profile/domain/usecases/profile/update_profile_use_case.dart';
import '../../../../profile/presentation/controller/user_controller.dart';
import '../../../../profile/presentation/state/profile_state.dart';
import '../controller/app_info_controller.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserController>(
          create: (context) => UserController(
            getCurrentUserUseCase: context.read<GetCurrentUserUseCase>(),
            updateProfileUseCase: context.read<UpdateProfileUseCase>(),
            isLoggedInUseCase: context.read<IsLoggedInUseCase>(),
            logoutUseCase: context.read<LogoutUseCase>(),
            deleteAccountUseCase: context.read<DeleteAccountUseCase>(),
            analytics: context.read<AnalyticsService>(),
          ),
        ),
        BlocProvider<AppInfoController>(
          create: (context) => AppInfoController(),
        ),
      ],
      child: _build(context),
    );
  }

  Widget _build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          BlocBuilder<UserController, ProfileState>(
            builder: (BuildContext context, ProfileState state) {
              final isLoggedIn = context.read<UserController>().isLoggedIn();
              if (isLoggedIn && state.user != null) {
                final user = state.user!;
                return UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                  ),
                  accountName: Text(
                    user.name ?? '',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  accountEmail: Text(user.email ?? ''),
                  currentAccountPicture: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: AppColors.primary,
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),

          ListTile(
            leading: const Icon(Icons.menu_book_rounded),
            title: Text(S.of(context).booksStore),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.bookmarks_rounded),
            title: Text(S.of(context).myBookmarks),
            onTap: () {
              Navigator.pop(context);

              Navigator.pushNamed(context, AppRoutes.bookmarks);
            },
          ),

          ListTile(
            leading: const Icon(Icons.account_circle_rounded),
            title: Text(S.of(context).myAccount),
            onTap: () {
              Navigator.pop(context);

              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings_rounded),
            title: Text(S.of(context).settings),
            onTap: () {
              Navigator.pop(context);

              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),

          const Divider(),

          BlocBuilder<UserController, ProfileState>(
            builder: (BuildContext context, ProfileState state) {
              final isLoggedIn = context.read<UserController>().isLoggedIn();
              if (isLoggedIn) {
                return ListTile(
                  leading: const Icon(Icons.logout, color: AppColors.red),
                  title: Text(
                    S.of(context).btnLogout,
                    style: TextStyle(color: AppColors.red),
                  ),
                  onTap: () async {
                    Navigator.pop(context);

                    final logoutSuccess = await context
                        .read<UserController>()
                        .logout();

                    if (logoutSuccess && !context.mounted) return;
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                );
              }
              return const SizedBox();
            },
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocBuilder<AppInfoController, PackageInfo?>(
              builder: (BuildContext context, PackageInfo? info) {
                final version = info?.version ?? "1.0.0";
                return Text(
                  S.of(context).version(version),
                  style: TextStyle(color: AppColors.grey),
                );
              },
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}
