import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:radd_al_mukhtar/shared/widgets/app_navigation_drawer.dart';

import '../../../../core/router/route_paths.dart';
import '../providers/bookmarks_provider.dart';
import '../widgets/bookmark_card.dart';
import '../widgets/empty_bookmarks.dart';
import '../../application/bookmarks_controller.dart';

class BookmarksPage extends ConsumerWidget {
  const BookmarksPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarksAsync = ref.watch(bookmarksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks')),

      drawer: const AppNavigationDrawer(),
      body: bookmarksAsync.when(
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },

        error: (error, stackTrace) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(error.toString(), textAlign: TextAlign.center),
            ),
          );
        },

        data: (items) {
          if (items.isEmpty) {
            return const EmptyBookmarks();
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: items.length,

            itemBuilder: (context, index) {
              final item = items[index];

              final bookmark = item.bookmark;
              final topic = item.topic;

              return BookmarkCard(
                topic: topic,

                onTap: () {
                  context.push(RoutePaths.readerForTopic(topic.id));
                },

                onRemove: () {
                  ref
                      .read(bookmarksControllerProvider.notifier)
                      .removeBookmark(bookmark.topicId);
                },
              );
            },
          );
        },
      ),
    );
  }
}
