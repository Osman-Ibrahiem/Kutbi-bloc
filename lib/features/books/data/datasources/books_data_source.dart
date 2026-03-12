import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/remote/api/http_client.dart';
import '../models/book_model.dart';
import 'books_json_data_source.dart';
import 'books_remote_data_source.dart';

abstract class BooksDataSource {
  Future<List<BookModel>> fetchNewBooks();

  Future<BookModel> getBookDetails(String isbn);
}

final booksDataSourceProvider = Provider<BooksDataSource>(
  // (ref) => BooksRemoteDataSource(ref.read(apiClientProvider)),
  (ref) => BooksJsonDataSource(),
);
