import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/generated/l10n.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../books/domain/models/book.dart';
import '../controller/bookmarks_controller.dart';

class BookmarkButton extends StatelessWidget {
  final Book book;

  const BookmarkButton({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final isBookmarked = context.read<BookmarksController>().isBookmarked(
      book.id,
    );

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final backgroundColor = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurface;

    return IconButton(
      icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
      color: isBookmarked ? AppColors.primary : AppColors.grey,
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor.withAlpha(50),
      ),
      onPressed: () {
        context.read<BookmarksController>().toggle(book);

        AppSnackBar.showSuccess(
          context,
          isBookmarked
              ? S.of(context).bookmarks_removed
              : S.of(context).bookmarks_added,
        );
      },
    );
  }
}
