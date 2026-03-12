import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/generated/l10n.dart';
import '../../../../core/widgets/error_layout.dart';
import '../../../books/domain/models/book.dart';
import '../../../books/presentation/books_list/widgets/books_list_view.dart';
import '../controller/bookmarks_controller.dart';

class BookmarksScreenBody extends StatelessWidget {
  const BookmarksScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookmarksController, List<Book>>(builder: _build);
  }

  Widget _build(BuildContext context, List<Book> bookmarks) {
    return bookmarks.isEmpty
        ? ErrorLayout.empty(
            icon: Icons.bookmarks_outlined,
            title: S.of(context).noBookmarks,
          )
        : BooksListView(books: bookmarks);
  }
}
