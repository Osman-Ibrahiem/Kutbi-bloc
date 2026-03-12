import '../../repositories/bookmarks_repository.dart';

class IsBookmarkedUseCase {
  final BookmarksRepository repository;

  IsBookmarkedUseCase(this.repository);

  bool call(String id) {
    return repository.isBookmarked(id);
  }
}
