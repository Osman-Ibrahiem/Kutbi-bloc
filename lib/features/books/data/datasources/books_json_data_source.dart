import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../../core/utils/api_exception.dart';
import '../models/book_model.dart';
import '../models/books_response.dart';
import 'books_data_source.dart';

class BooksJsonDataSource implements BooksDataSource {
  BooksJsonDataSource();

  @override
  Future<List<BookModel>> fetchNewBooks() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/json/new_books.json',
      );

      final Map<String, dynamic> response = json.decode(jsonString);

      final booksResponse = BooksResponse.fromJson(response);

      if (booksResponse.error != "0") {
        throw ServerException(message: "JSON Error: ${booksResponse.error}");
      }

      return booksResponse.books ?? [];
    } catch (e) {
      throw DataParsingException(
        message: "Failed to parse json books response: $e",
      );
    }
  }

  @override
  Future<BookModel> getBookDetails(String isbn) async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/json/book_details/$isbn.json',
      );

      final Map<String, dynamic> response = json.decode(jsonString);

      return BookModel.fromJson(response);
    } catch (e) {
      throw DataParsingException(
        message: "Failed to parse json book details: $e",
      );
    }
  }
}
