import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      child: ListTile(
        onTap: onTap,

        leading: const Icon(
          Icons.menu_book_rounded,
        ),

        title: Text(
          book.titlePs,
          style: theme.textTheme.titleMedium,
        ),

        subtitle: Text(
          book.titleAr,
          textDirection: TextDirection.rtl,
        ),

        trailing: const Icon(
          Icons.chevron_right,
        ),
      ),
    );
  }
}