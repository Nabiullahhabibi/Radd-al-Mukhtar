import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/model/bookmark_with_topic.dart';
import '../../../../providers/repository_provider.dart';

final bookmarksProvider =
    StreamProvider<List<BookmarkWithTopic>>((ref) {
  final repository =
      ref.watch(bookmarkRepositoryProvider);

  return repository.watchBookmarksWithTopics();
});