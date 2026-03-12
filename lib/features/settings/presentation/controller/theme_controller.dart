import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/app_theme_mode.dart';
import '../../domain/usecases/settings/get_current_theme_mode_use_case.dart';
import '../../domain/usecases/settings/set_current_theme_mode_use_case.dart';

class ThemeController extends Cubit<AppThemeMode> {
  late final GetCurrentThemeModeUseCase _getCurrentThemeModeUseCase;
  late final SetCurrentThemeModeUseCase _setCurrentThemeModeUseCase;

  ThemeController({
    required GetCurrentThemeModeUseCase getCurrentThemeModeUseCase,
    required SetCurrentThemeModeUseCase setCurrentThemeModeUseCase,
  }) : super(AppThemeMode.system) {
    _getCurrentThemeModeUseCase = getCurrentThemeModeUseCase;
    _setCurrentThemeModeUseCase = setCurrentThemeModeUseCase;

    Future.microtask(() => emit(_getCurrentThemeModeUseCase()));
  }

  void changeTheme(AppThemeMode themeMode) {
    _setCurrentThemeModeUseCase(themeMode);
    emit(_getCurrentThemeModeUseCase());
  }

  AppThemeMode get currentThemeMode => state;
}
