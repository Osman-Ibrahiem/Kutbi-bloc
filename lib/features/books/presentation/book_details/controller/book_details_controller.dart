import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/remote/baas/analytics_service.dart';
import '../../../domain/models/book.dart';
import '../../../domain/usecases/book_details/get_book_details_usecase.dart';
import '../state/book_details_state.dart';

class BookDetailsController extends Cubit<BookDetailsState> {
  final String isbn;
  late final GetBookDetailsUseCase getBookDetailsUseCase;
  late final AnalyticsService _analytics;

  BookDetailsController({
    required this.isbn,
    required this.getBookDetailsUseCase,
    required AnalyticsService analytics,
  }) : super(Initial()) {
    _analytics = analytics;
    Future.microtask(() => _getBookDetails());
  }

  Future<void> _getBookDetails() async {
    try {
      final book = await getBookDetailsUseCase(isbn);
      await _logOpenBookDetails(book);
      emit(Loaded(book));
    } catch (e) {
      emit(Failure("Failed to fetch book details"));
    }
  }

  Future<void> _logOpenBookDetails(Book book) async {
    await _analytics.logEvent(
      'view_book_details',
      parameters: {
        'book_id': book.id,
        'book_title': book.title,
        'price': book.price,
      },
    );
  }
}
