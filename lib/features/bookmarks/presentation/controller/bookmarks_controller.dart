import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/remote/baas/analytics_service.dart';
import '../../../books/domain/models/book.dart';
import '../../domain/usecases/bookmarks/get_bookmarks_use_case.dart';
import '../../domain/usecases/bookmarks/is_bookmarked_use_case.dart';
import '../../domain/usecases/bookmarks/toggle_bookmark_use_case.dart';

class BookmarksController extends Cubit<List<Book>> {
  late final GetBookmarksUseCase _getBookmarksUseCase;
  late final ToggleBookmarkUseCase _toggleBookmarkUseCase;
  late final IsBookmarkedUseCase _isBookmarkedUseCase;
  late final AnalyticsService _analytics;

  BookmarksController({
    required GetBookmarksUseCase getBookmarksUseCase,
    required ToggleBookmarkUseCase toggleBookmarkUseCase,
    required IsBookmarkedUseCase isBookmarkedUseCase,
    required AnalyticsService analytics,
  }) : super([]) {
    _getBookmarksUseCase = getBookmarksUseCase;
    _toggleBookmarkUseCase = toggleBookmarkUseCase;
    _isBookmarkedUseCase = isBookmarkedUseCase;
    _analytics = analytics;

    Future.microtask(() => emit(_getBookmarksUseCase()));
  }

  Future<void> toggle(Book book) async {
    final isBookmarked = state.any((book) => book.id == book.id);
    await _toggleBookmarkUseCase(book);
    await _logToggleBookmarks(book, isBookmarked);
    emit(_getBookmarksUseCase());
  }

  Future<void> _logToggleBookmarks(Book book, bool isBookmarked) async {
    await _analytics.logEvent(
      isBookmarked ? 'remove_from_bookmarks' : 'add_to_bookmarks',
      parameters: {
        'book_id': book.id,
        'book_title': book.title,
        'price': book.price,
      },
    );
  }

  bool isBookmarked(String id) => _isBookmarkedUseCase(id);
}
