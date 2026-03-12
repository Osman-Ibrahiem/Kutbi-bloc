import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/services/remote/baas/analytics_service.dart';
import '../../../../../core/widgets/error_layout.dart';
import '../../../../bookmarks/domain/usecases/bookmarks/get_bookmarks_use_case.dart';
import '../../../../bookmarks/domain/usecases/bookmarks/is_bookmarked_use_case.dart';
import '../../../../bookmarks/domain/usecases/bookmarks/toggle_bookmark_use_case.dart';
import '../../../../bookmarks/presentation/controller/bookmarks_controller.dart';
import '../../../../bookmarks/presentation/widgets/bookmark_button.dart';
import '../../../domain/models/book.dart';
import '../../../domain/usecases/book_details/get_book_details_usecase.dart';
import '../controller/book_details_controller.dart';
import '../state/book_details_state.dart';
import '../widgets/book_details_screen_body.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookId = ModalRoute.of(context)!.settings.arguments as String;
    return MultiBlocProvider(
      providers: [
        BlocProvider<BookDetailsController>(
          create: (BuildContext context) => BookDetailsController(
            isbn: bookId,
            getBookDetailsUseCase: context.read<GetBookDetailsUseCase>(),
            analytics: context.read<AnalyticsService>(),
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          BlocBuilder<BookDetailsController, BookDetailsState>(
            builder: (BuildContext context, BookDetailsState state) {
              if (state is Loaded) {
                final book = state.book;
                return BookmarkButton(book: book);
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: BlocBuilder<BookDetailsController, BookDetailsState>(
        builder: (BuildContext context, BookDetailsState state) {
          return switch (state) {
            Loaded() => BookDetailsScreenBody(book: state.book),
            Failure() => ErrorLayout.unknownError(
              message: "Error: ${state.message}",
            ),
            _ => Skeletonizer(child: BookDetailsScreenBody(book: Book.dummy)),
          };
        },
      ),
    );
  }
}
