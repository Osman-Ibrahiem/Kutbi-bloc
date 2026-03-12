import '../../models/book.dart';
import '../../repositories/books_repository.dart';

class GetBookDetailsUseCase {
  final BooksRepository repository;

  GetBookDetailsUseCase(this.repository);

  Future<Book> call(String isbn) {
    return repository.getBookDetails(isbn);
  }
}
