import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_colors.dart';
import '../controllers/splash_controller.dart';
import '../state/splash_state.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashController, SplashState>(
      builder: (BuildContext context, SplashState state) =>
          _build(context, state),
    );
  }

  Widget _build(BuildContext context, SplashState state) {
    final showGradient = state is! Solid;

    final colors = showGradient
        ? [AppColors.primary, AppColors.primaryDark]
        : [AppColors.primary, AppColors.primary];

    final decoration = BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      decoration: decoration,
    );
  }
}
