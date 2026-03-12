import '../../../../books/domain/models/book.dart';
import '../../repositories/bookmarks_repository.dart';

class GetBookmarksUseCase {
  final BookmarksRepository repository;

  GetBookmarksUseCase(this.repository);

  List<Book> call() {
    return repository.getBookmarks();
  }
}
