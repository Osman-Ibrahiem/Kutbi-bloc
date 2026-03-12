import '../../../../books/domain/models/book.dart';
import '../../repositories/bookmarks_repository.dart';

class ToggleBookmarkUseCase {
  final BookmarksRepository repository;

  ToggleBookmarkUseCase(this.repository);

  Future<void> call(Book book) async {
    return await repository.toggleBookmark(book);
  }
}
