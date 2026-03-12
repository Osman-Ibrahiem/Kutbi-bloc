import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/routing/app_routes.dart';
import '../../../domain/usecases/splash/is_logged_in_use_case.dart';
import '../controllers/splash_controller.dart';
import '../state/splash_state.dart';
import '../widgets/splash_screen_body.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SplashController>(
      create: (context) => SplashController(
        isLoggedInUseCase: context.read<IsLoggedInUseCase>(),
      ),
      child: BlocListener<SplashController, SplashState>(
        listener: _handleStateChange,
        child: const Scaffold(body: SplashScreenBody()),
      ),
    );
  }

  void _handleStateChange(BuildContext context, SplashState state) {
    if (!context.mounted) return;
    if (state is Authenticated) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.booksList);
    } else if (state is Unauthenticated) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }
}
