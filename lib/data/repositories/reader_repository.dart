import '../database/app_database.dart';
import '../database/daos/bookmark_dao.dart';
import '../database/daos/topic_dao.dart';

class ReaderRepository {
  final TopicDao _topicDao;
  final BookmarkDao _bookmarkDao;

  const ReaderRepository({
    required TopicDao topicDao,
    required BookmarkDao bookmarkDao,
  })  : _topicDao = topicDao,
        _bookmarkDao = bookmarkDao;

  // ===========================================================================
  // Topic
  // ===========================================================================

  /// Returns a single topic.
  Future<Topic?> getTopic(int topicId) {
    return _topicDao.getTopic(topicId);
  }

  /// Watches a single topic for changes.
  Stream<Topic?> watchTopic(int topicId) {
    return _topicDao.watchTopic(topicId);
  }

  /// Returns all topics belonging to a chapter.
  Future<List<Topic>> getTopics(int chapterId) {
    return _topicDao.getTopics(chapterId);
  }

  /// Watches all topics belonging to a chapter.
  Stream<List<Topic>> watchTopics(int chapterId) {
    return _topicDao.watchTopics(chapterId);
  }

  // ===========================================================================
  // Topic Navigation
  // ===========================================================================

  /// Returns the topic immediately before the current topic.
  ///
  /// Returns null when the current topic is the first topic.
  Future<Topic?> getPreviousTopic({
    required int chapterId,
    required int currentSortOrder,
  }) {
    return _topicDao.getPreviousTopic(
      chapterId: chapterId,
      currentSortOrder: currentSortOrder,
    );
  }

  /// Returns the topic immediately after the current topic.
  ///
  /// Returns null when the current topic is the last topic.
  Future<Topic?> getNextTopic({
    required int chapterId,
    required int currentSortOrder,
  }) {
    return _topicDao.getNextTopic(
      chapterId: chapterId,
      currentSortOrder: currentSortOrder,
    );
  }

  /// Returns the first topic in a chapter.
  Future<Topic?> getFirstTopic(int chapterId) {
    return _topicDao.getFirstTopic(chapterId);
  }

  /// Returns the last topic in a chapter.
  Future<Topic?> getLastTopic(int chapterId) {
    return _topicDao.getLastTopic(chapterId);
  }

  // ===========================================================================
  // Bookmark
  // ===========================================================================

  /// Returns true when the topic is bookmarked.
  Future<bool> isBookmarked(int topicId) {
    return _bookmarkDao.isBookmarked(topicId);
  }

  /// Watches the bookmark state of a topic.
  Stream<bool> watchIsBookmarked(int topicId) {
    return _bookmarkDao.watchIsBookmarked(topicId);
  }

  /// Adds a bookmark to a topic.
  Future<void> addBookmark(int topicId) {
    return _bookmarkDao.addTopicBookmark(topicId);
  }

  /// Removes the bookmark from a topic.
  Future<void> removeBookmark(int topicId) {
    return _bookmarkDao.removeBookmark(topicId);
  }

  /// Toggles the bookmark state.
  ///
  /// Returns:
  /// - true  → topic is now bookmarked
  /// - false → topic is now unbookmarked
  Future<bool> toggleBookmark(int topicId) {
    return _bookmarkDao.toggleBookmark(topicId);
  }
}