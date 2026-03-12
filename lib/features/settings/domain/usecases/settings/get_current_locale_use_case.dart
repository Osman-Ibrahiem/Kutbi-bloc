import '../../models/app_locale.dart';
import '../../repositories/settings_repository.dart';

class GetCurrentLocaleUseCase {
  final SettingsRepository repository;

  GetCurrentLocaleUseCase(this.repository);

  AppLocale call() {
    return repository.getCurrentLocale();
  }
}
