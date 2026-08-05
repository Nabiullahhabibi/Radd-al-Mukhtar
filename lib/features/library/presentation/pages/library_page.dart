import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/library_provider.dart';
import '../widgets/book_card.dart';
import '../widgets/empty_library.dart';
import '../widgets/library_error.dart';
import '../widgets/library_loading.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final books = ref.watch(booksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
      ),

      body: books.when(
        loading: () => const LibraryLoading(),

        error: (error, _) =>
            LibraryError(error: error),

        data: (items) {
          if (items.isEmpty) {
            return const EmptyLibrary();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),

            itemCount: items.length,

            separatorBuilder: (_, __) =>
                const SizedBox(height: 12),

            itemBuilder: (_, index) {
              final book = items[index];

              return BookCard(
                book: book,
                onTap: () {
                  // Next step:
                  // context.push('/chapters/${book.id}');
                },
              );
            },
          );
        },
      ),
    );
  }
}