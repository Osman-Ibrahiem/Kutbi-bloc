import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/generated/l10n.dart';
import '../../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../bookmarks/domain/usecases/bookmarks/get_bookmarks_use_case.dart';
import '../../../../bookmarks/domain/usecases/bookmarks/is_bookmarked_use_case.dart';
import '../../../../bookmarks/domain/usecases/bookmarks/toggle_bookmark_use_case.dart';
import '../../../../bookmarks/presentation/controller/bookmarks_controller.dart';
import '../../../domain/usecases/books_list/get_new_books_usecase.dart';
import '../controller/books_list_controller.dart';
import '../widgets/books_list_screen_body.dart';
import '../widgets/main_drawer.dart';

class BooksListScreen extends StatelessWidget {
  const BooksListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<BooksListController>(
          create: (BuildContext context) => BooksListController(
            getNewBooksUseCase: context.read<GetNewBooksUseCase>(),
          ),
        ),
        BlocProvider<BookmarksController>(
          create: (BuildContext context) => BookmarksController(
            getBookmarksUseCase: context.read<GetBookmarksUseCase>(),
            toggleBookmarkUseCase: context.read<ToggleBookmarkUseCase>(),
            isBookmarkedUseCase: context.read<IsBookmarkedUseCase>(),
            analytics: context.read<AnalyticsService>(),
          ),
        ),
      ],
      child: _build(context),
    );
  }

  Widget _build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.of(context).appTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              S.of(context).appSubTitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        centerTitle: false,
      ),
      drawer: const MainDrawer(),
      body: const BooksListScreenBody(),
    );
  }
}
