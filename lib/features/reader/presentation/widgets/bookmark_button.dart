import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/reader_provider.dart';

class BookmarkButton extends ConsumerWidget {
  final int topicId;

  const BookmarkButton({
    super.key,
    required this.topicId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bookmarkAsync =
        ref.watch(readerBookmarkProvider(topicId));

    return bookmarkAsync.when(
      // -----------------------------------------------------------------------
      // Loading
      // -----------------------------------------------------------------------

      loading: () {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
        );
      },

      // -----------------------------------------------------------------------
      // Error
      // -----------------------------------------------------------------------

      error: (_, __) {
        return IconButton(
          onPressed: () {
            ref.invalidate(
              readerBookmarkProvider(topicId),
            );
          },
          icon: const Icon(
            Icons.bookmark_border,
          ),
        );
      },

      // -----------------------------------------------------------------------
      // Data
      // -----------------------------------------------------------------------

      data: (isBookmarked) {
        return IconButton(
          tooltip: isBookmarked
              ? 'Remove bookmark'
              : 'Bookmark',

          icon: Icon(
            isBookmarked
                ? Icons.bookmark
                : Icons.bookmark_border,
          ),

          onPressed: () async {
            final controller =
                ref.read(readerControllerProvider);

            await controller.toggleBookmark(
              topicId,
            );
          },
        );
      },
    );
  }
}