import '../../../domain/models/book.dart';

sealed class BookDetailsState {}

class Initial extends BookDetailsState {}

class Loading extends BookDetailsState {}

class Loaded extends BookDetailsState {
  final Book book;

  Loaded(this.book);
}

class Failure extends BookDetailsState {
  final String message;

  Failure(this.message);
}
