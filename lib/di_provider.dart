import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'core/services/local/configuration/local_configuration.dart';
import 'core/services/local/configuration/shared_prefs_service.dart';
import 'core/services/local/database/hive_service.dart';
import 'core/services/local/database/local_database.dart';
import 'core/services/remote/api/api_client.dart';
import 'core/services/remote/api/http_client.dart';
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
import 'features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
import 'features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'features/bookmarks/domain/usecases/bookmarks/get_bookmarks_use_case.dart';
import 'features/bookmarks/domain/usecases/bookmarks/is_bookmarked_use_case.dart';
import 'features/bookmarks/domain/usecases/bookmarks/toggle_bookmark_use_case.dart';
import 'features/books/data/datasources/books_data_source.dart';
import 'features/books/data/datasources/books_json_data_source.dart';
import 'features/books/data/models/book_model.dart';
import 'features/books/data/repositories/books_repository_impl.dart';
import 'features/books/domain/repositories/books_repository.dart';
import 'features/books/domain/usecases/book_details/get_book_details_usecase.dart';
import 'features/books/domain/usecases/books_list/get_new_books_usecase.dart';
import 'features/profile/domain/usecases/profile/delete_account_use_case.dart';
import 'features/profile/domain/usecases/profile/get_current_user_use_case.dart';
import 'features/profile/domain/usecases/profile/update_profile_use_case.dart';
import 'features/settings/data/datasource/settings_local_data_source.dart';
import 'features/settings/data/repositories/settings_repository_impl.dart';
import 'features/settings/domain/repositories/settings_repository.dart';
import 'features/settings/domain/usecases/settings/get_current_locale_use_case.dart';
import 'features/settings/domain/usecases/settings/get_current_theme_mode_use_case.dart';
import 'features/settings/domain/usecases/settings/set_current_locale_use_case.dart';
import 'features/settings/domain/usecases/settings/set_current_theme_mode_use_case.dart';

class DiProvider extends StatelessWidget {
  const DiProvider({
    super.key,
    required this.sharedPreferences,
    required this.bookmarksBox,
    required this.child,
  });

  final SharedPreferences sharedPreferences;
  final Box<BookModel> bookmarksBox;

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
          create: (context) => LoginUseCase(context.read<AuthRepository>()),
        ),
        RepositoryProvider<RegisterUseCase>(
          create: (context) => RegisterUseCase(context.read<AuthRepository>()),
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
        RepositoryProvider<http.Client>.value(value: http.Client()),
        RepositoryProvider<ApiClient>(
          create: (context) => HttpClient(
            baseUrl: 'https://api.itbook.store/1.0/',
            client: context.read<http.Client>(),
          ),
        ),
        RepositoryProvider<BooksDataSource>(
          // create: (context) => BooksRemoteDataSource(context.read<ApiClient>()),
          create: (context) => BooksJsonDataSource(),
        ),
        RepositoryProvider<BooksRepository>(
          create: (context) =>
              BooksRepositoryImpl(dataSource: context.read<BooksDataSource>()),
        ),
        RepositoryProvider<GetNewBooksUseCase>(
          create: (context) =>
              GetNewBooksUseCase(context.read<BooksRepository>()),
        ),
        RepositoryProvider<GetBookDetailsUseCase>(
          create: (context) =>
              GetBookDetailsUseCase(context.read<BooksRepository>()),
        ),
        RepositoryProvider<Box<BookModel>>.value(value: bookmarksBox),
        RepositoryProvider<LocalDatabase>(
          create: (context) => HiveService(context.read<Box<BookModel>>()),
        ),
        RepositoryProvider<BookmarksRepository>(
          create: (context) =>
              BookmarksRepositoryImpl(context.read<LocalDatabase>()),
        ),
        RepositoryProvider<GetBookmarksUseCase>(
          create: (context) =>
              GetBookmarksUseCase(context.read<BookmarksRepository>()),
        ),
        RepositoryProvider<ToggleBookmarkUseCase>(
          create: (context) =>
              ToggleBookmarkUseCase(context.read<BookmarksRepository>()),
        ),
        RepositoryProvider<IsBookmarkedUseCase>(
          create: (context) =>
              IsBookmarkedUseCase(context.read<BookmarksRepository>()),
        ),
        RepositoryProvider<SettingsLocalDataSource>(
          create: (context) =>
              SettingsLocalDataSource(context.read<LocalConfiguration>()),
        ),
        RepositoryProvider<SettingsRepository>(
          create: (context) =>
              SettingsRepositoryImpl(context.read<SettingsLocalDataSource>()),
        ),
        RepositoryProvider<GetCurrentLocaleUseCase>(
          create: (context) =>
              GetCurrentLocaleUseCase(context.read<SettingsRepository>()),
        ),
        RepositoryProvider<SetCurrentLocaleUseCase>(
          create: (context) =>
              SetCurrentLocaleUseCase(context.read<SettingsRepository>()),
        ),
        RepositoryProvider<GetCurrentThemeModeUseCase>(
          create: (context) =>
              GetCurrentThemeModeUseCase(context.read<SettingsRepository>()),
        ),
        RepositoryProvider<SetCurrentThemeModeUseCase>(
          create: (context) =>
              SetCurrentThemeModeUseCase(context.read<SettingsRepository>()),
        ),
      ],
      child: child,
    );
  }
}
