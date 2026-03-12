import '../../models/book.dart';
import '../../repositories/books_repository.dart';

class GetNewBooksUseCase {
  final BooksRepository repository;

  GetNewBooksUseCase(this.repository);

  Future<List<Book>> call() {
    return repository.getNewBooks();
  }
}
