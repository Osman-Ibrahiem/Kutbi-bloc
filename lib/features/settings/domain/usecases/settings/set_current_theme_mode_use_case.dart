import '../../models/app_theme_mode.dart';
import '../../repositories/settings_repository.dart';

class SetCurrentThemeModeUseCase {
  final SettingsRepository repository;

  SetCurrentThemeModeUseCase(this.repository);

  Future<void> call(AppThemeMode themeMode) {
    return repository.setCurrentThemeMode(themeMode);
  }
}
