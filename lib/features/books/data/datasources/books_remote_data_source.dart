import '../../../../core/services/remote/api/api_client.dart';
import '../../../../core/utils/api_exception.dart';
import '../models/book_model.dart';
import '../models/books_response.dart';
import 'books_data_source.dart';

class BooksRemoteDataSource implements BooksDataSource {
  final ApiClient _apiClient;

  BooksRemoteDataSource(this._apiClient);

  @override
  Future<List<BookModel>> fetchNewBooks() async {
    final response = await _apiClient.get(endpoint: 'new');

    try {
      final booksResponse = BooksResponse.fromJson(response);

      if (booksResponse.error != "0") {
        throw ServerException(message: "API Error: ${booksResponse.error}");
      }

      return booksResponse.books ?? [];
    } on ApiException {
      rethrow;
    } catch (e) {
      throw DataParsingException(message: "Failed to parse books response: $e");
    }
  }

  @override
  Future<BookModel> getBookDetails(String isbn) async {
    final response = await _apiClient.get(endpoint: '/books/$isbn');

    try {
      return BookModel.fromJson(response);
    } catch (e) {
      throw DataParsingException(message: "Failed to parse book details: $e");
    }
  }
}
