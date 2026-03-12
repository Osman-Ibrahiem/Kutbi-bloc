import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/generated/l10n.dart';
import 'core/routing/app_routes.dart';
import 'core/services/remote/baas/analytics_service.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/domain/usecases/settings/get_current_locale_use_case.dart';
import 'features/settings/domain/usecases/settings/get_current_theme_mode_use_case.dart';
import 'features/settings/domain/usecases/settings/set_current_locale_use_case.dart';
import 'features/settings/domain/usecases/settings/set_current_theme_mode_use_case.dart';
import 'features/settings/presentation/controller/locale_controller.dart';
import 'features/settings/presentation/controller/theme_controller.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeController>(
          create: (BuildContext context) => ThemeController(
            getCurrentThemeModeUseCase: context
                .read<GetCurrentThemeModeUseCase>(),
            setCurrentThemeModeUseCase: context
                .read<SetCurrentThemeModeUseCase>(),
          ),
        ),
        BlocProvider<LocaleController>(
          create: (BuildContext context) => LocaleController(
            getCurrentLocaleUseCase: context.read<GetCurrentLocaleUseCase>(),
            setCurrentLocaleUseCase: context.read<SetCurrentLocaleUseCase>(),
          ),
        ),
      ],
      child: Builder(builder: _build),
    );
  }

  Widget _build(BuildContext context) {
    final themeMode = context.watch<ThemeController>().state;
    final locale = context.watch<LocaleController>().state;
    final analyticsService = context.read<AnalyticsService>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => S.of(context).appTitle,
      initialRoute: AppRoutes.initial,
      routes: AppRoutes.routes,
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      locale: locale.toLocale,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode.toThemeMode,
      navigatorObservers: [analyticsService.observer],
    );
  }
}
