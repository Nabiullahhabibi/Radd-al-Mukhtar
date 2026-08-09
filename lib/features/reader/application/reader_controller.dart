import '../../../data/database/app_database.dart';
import '../../../data/repositories/reader_repository.dart';

class ReaderController {
  final ReaderRepository _repository;

  const ReaderController(this._repository);

  // ---------------------------------------------------------------------------
  // Topic
  // ---------------------------------------------------------------------------

  Future<Topic?> getTopic(int topicId) {
    return _repository.getTopic(topicId);
  }

  Stream<Topic?> watchTopic(int topicId) {
    return _repository.watchTopic(topicId);
  }

  // ---------------------------------------------------------------------------
  // Navigation
  // ---------------------------------------------------------------------------

  Future<Topic?> getPreviousTopic({
    required int chapterId,
    required int currentSortOrder,
  }) {
    return _repository.getPreviousTopic(
      chapterId: chapterId,
      currentSortOrder: currentSortOrder,
    );
  }

  Future<Topic?> getNextTopic({
    required int chapterId,
    required int currentSortOrder,
  }) {
    return _repository.getNextTopic(
      chapterId: chapterId,
      currentSortOrder: currentSortOrder,
    );
  }

  // ---------------------------------------------------------------------------
  // Bookmark
  // ---------------------------------------------------------------------------

  Future<bool> isBookmarked(int topicId) {
    return _repository.isBookmarked(topicId);
  }

  Future<void> addBookmark(int topicId) {
    return _repository.addBookmark(topicId);
  }

  Future<void> removeBookmark(int topicId) {
    return _repository.removeBookmark(topicId);
  }

  Future<void> toggleBookmark(int topicId) async {
    final bookmarked = await isBookmarked(topicId);

    if (bookmarked) {
      await removeBookmark(topicId);
    } else {
      await addBookmark(topicId);
    }
  }
}