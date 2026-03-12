import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/generated/l10n.dart';
import '../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/usecases/bookmarks/get_bookmarks_use_case.dart';
import '../../domain/usecases/bookmarks/is_bookmarked_use_case.dart';
import '../../domain/usecases/bookmarks/toggle_bookmark_use_case.dart';
import '../controller/bookmarks_controller.dart';
import '../widgets/bookmarks_screen_body.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BookmarksController>(
      create: (BuildContext context) => BookmarksController(
        getBookmarksUseCase: context.read<GetBookmarksUseCase>(),
        toggleBookmarkUseCase: context.read<ToggleBookmarkUseCase>(),
        isBookmarkedUseCase: context.read<IsBookmarkedUseCase>(),
        analytics: context.read<AnalyticsService>(),
      ),
      child: _build(context),
    );
  }

  Widget _build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          S.of(context).myBookmarks,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: const BookmarksScreenBody(),
    );
  }
}
