import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/bookmark_repository.dart';
import '../../../providers/repository_provider.dart';

final bookmarksControllerProvider =
    AsyncNotifierProvider<BookmarksController, void>(
  BookmarksController.new,
);

class BookmarksController extends AsyncNotifier<void> {
  late final BookmarkRepository _repository;

  @override
  Future<void> build() async {
    _repository = ref.read(bookmarkRepositoryProvider);
  }

  // ===========================================================================
  // Remove
  // ===========================================================================

  Future<void> removeBookmark(int topicId) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
      () => _repository.removeBookmark(topicId),
    );
  }

  // ===========================================================================
  // Toggle
  // ===========================================================================

  Future<bool> toggleBookmark(int topicId) {
    return _repository.toggleBookmark(topicId);
  }
}