import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/books_list/get_new_books_usecase.dart';
import '../state/books_list_state.dart';

class BooksListController extends Cubit<BooksListState> {
  late final GetNewBooksUseCase _getNewBooksUseCase;

  BooksListController({required GetNewBooksUseCase getNewBooksUseCase})
    : super(Initial()) {
    _getNewBooksUseCase = getNewBooksUseCase;
    Future.microtask(() => getNewBooks());
  }

  Future<void> getNewBooks({bool isRefreshing = false}) async {
    if (state is Loading) return;

    if (!isRefreshing) {
      emit(Loading());
    }

    try {
      final books = await _getNewBooksUseCase();
      emit(Loaded(books));
    } catch (e) {
      emit(Failure("Failed to fetch books"));
    }
  }
}
