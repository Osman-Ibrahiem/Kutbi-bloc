import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/error_layout.dart';
import '../../../domain/models/book.dart';
import '../controller/books_list_controller.dart';
import '../state/books_list_state.dart';
import 'books_list_view.dart';

class BooksListScreenBody extends StatelessWidget {
  const BooksListScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BooksListController, BooksListState>(builder: _build);
  }

  Widget _build(BuildContext context, BooksListState state) {
    return switch (state) {
      Loading() => BooksListView(
        books: List.filled(7, Book.dummy),
        isLoading: true,
      ),
      Loaded(books: final books) => RefreshIndicator(
        onRefresh: () async {
          await context.read<BooksListController>().getNewBooks(
            isRefreshing: true,
          );
        },
        child: BooksListView(books: books),
      ),
      Failure(message: final message) => ErrorLayout.unknownError(
        message: message,
        onRetry: () {
          context.read<BooksListController>().getNewBooks();
        },
      ),
      _ => const SizedBox(),
    };
  }
}
