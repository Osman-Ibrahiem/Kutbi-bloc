import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/services/local/configuration/local_configuration.dart';
import 'core/services/local/configuration/shared_prefs_service.dart';
import 'core/services/remote/baas/analytics_service.dart';
import 'core/services/remote/baas/auth_service.dart';
import 'core/services/remote/baas/firebase_analytics_service.dart';
import 'core/services/remote/baas/firebase_auth_service.dart';
import 'features/auth/data/datasources/auth_data_source.dart';
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login/login_use_case.dart';
import 'features/auth/domain/usecases/login/logout_use_case.dart';
import 'features/auth/domain/usecases/register/register_use_case.dart';
import 'features/auth/domain/usecases/splash/is_logged_in_use_case.dart';
import 'features/profile/domain/usecases/profile/delete_account_use_case.dart';
import 'features/profile/domain/usecases/profile/get_current_user_use_case.dart';
import 'features/profile/domain/usecases/profile/update_profile_use_case.dart';

class DiProvider extends StatelessWidget {
  const DiProvider({
    super.key,
    required this.sharedPreferences,
    required this.child,
  });

  final SharedPreferences sharedPreferences;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SharedPreferences>.value(value: sharedPreferences),
        RepositoryProvider<LocalConfiguration>(
          create: (context) =>
              SharedPrefsService(context.read<SharedPreferences>()),
        ),
        RepositoryProvider<AuthLocalDataSource>(
          create: (context) =>
              AuthLocalDataSource(context.read<LocalConfiguration>()),
        ),
        RepositoryProvider<FirebaseAuth>.value(value: FirebaseAuth.instance),
        RepositoryProvider<AuthService>(
          create: (context) =>
              FirebaseAuthService(context.read<FirebaseAuth>()),
        ),
        RepositoryProvider<AuthDataSource>(
          create: (context) => AuthDataSource(context.read<AuthService>()),
        ),
        RepositoryProvider<AuthRepository>(
          create: (context) => AuthRepositoryImpl(
            authDataSource: context.read<AuthDataSource>(),
            localDataSource: context.read<AuthLocalDataSource>(),
          ),
        ),
        RepositoryProvider<IsLoggedInUseCase>(
          create: (context) =>
              IsLoggedInUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<LoginUseCase>(
          create: (context) =>
              LoginUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<RegisterUseCase>(
          create: (context) =>
              RegisterUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<FirebaseAnalytics>.value(
          value: FirebaseAnalytics.instance,
        ),
        RepositoryProvider<AnalyticsService>(
          create: (context) =>
              FirebaseAnalyticsService(context.read<FirebaseAnalytics>()),
        ),
        RepositoryProvider<GetCurrentUserUseCase>(
          create: (context) =>
              GetCurrentUserUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<UpdateProfileUseCase>(
          create: (context) =>
              UpdateProfileUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<LogoutUseCase>(
          create: (context) => LogoutUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<DeleteAccountUseCase>(
          create: (context) =>
              DeleteAccountUseCase(context.read<AuthRepository>()),
        ),
      ],
      child: child,
    );
  }
}
