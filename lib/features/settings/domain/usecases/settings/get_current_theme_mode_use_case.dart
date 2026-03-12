import '../../models/app_theme_mode.dart';
import '../../repositories/settings_repository.dart';

class GetCurrentThemeModeUseCase {
  final SettingsRepository repository;

  GetCurrentThemeModeUseCase(this.repository);

  AppThemeMode call() {
    return repository.getCurrentThemeMode();
  }
}
