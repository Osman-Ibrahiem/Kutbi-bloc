import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/app_locale.dart';
import '../../domain/usecases/settings/get_current_locale_use_case.dart';
import '../../domain/usecases/settings/set_current_locale_use_case.dart';

class LocaleController extends Cubit<AppLocale> {
  late final GetCurrentLocaleUseCase _getCurrentLocaleUseCase;
  late final SetCurrentLocaleUseCase _setCurrentLocaleUseCase;

  LocaleController({
    required GetCurrentLocaleUseCase getCurrentLocaleUseCase,
    required SetCurrentLocaleUseCase setCurrentLocaleUseCase,
  }) : super(AppLocale.system) {
    _getCurrentLocaleUseCase = getCurrentLocaleUseCase;
    _setCurrentLocaleUseCase = setCurrentLocaleUseCase;

    Future.microtask(() => emit(_getCurrentLocaleUseCase()));
  }

  void changeLocale(AppLocale locale) {
    _setCurrentLocaleUseCase(locale);
    emit(_getCurrentLocaleUseCase());
  }

  AppLocale get currentLocale => state;
}
