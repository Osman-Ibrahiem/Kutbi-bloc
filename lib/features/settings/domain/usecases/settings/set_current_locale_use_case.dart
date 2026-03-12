import '../../models/app_locale.dart';
import '../../repositories/settings_repository.dart';

class SetCurrentLocaleUseCase {
  final SettingsRepository repository;

  SetCurrentLocaleUseCase(this.repository);

  Future<void> call(AppLocale locale) {
    return repository.setCurrentLocale(locale);
  }
}
