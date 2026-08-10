import '../database/app_database.dart';
import '../database/daos/bookmark_dao.dart';
import '../database/model/bookmark_with_topic.dart';
class BookmarkRepository {
  final BookmarkDao _bookmarkDao;

  const BookmarkRepository(this._bookmarkDao);

  // ===========================================================================
  // Bookmarks
  // ===========================================================================

  Future<List<Bookmark>> getBookmarks() {
    return _bookmarkDao.getBookmarks();
  }

  Future<Bookmark?> getBookmark(int id) {
    return _bookmarkDao.getBookmark(id);
  }

  Future<Bookmark?> getBookmarkForTopic(int topicId) {
    return _bookmarkDao.getBookmarkForTopic(topicId);
  }

  // ===========================================================================
  // Bookmarks + Topics
  // ===========================================================================

  /// Returns every bookmark together with its topic.
  Future<List<BookmarkWithTopic>> getBookmarksWithTopics() {
    return _bookmarkDao.getBookmarksWithTopics();
  }

  /// Watches every bookmark together with its topic.
  Stream<List<BookmarkWithTopic>> watchBookmarksWithTopics() {
    return _bookmarkDao.watchBookmarksWithTopics();
  }

  // ===========================================================================
  // State
  // ===========================================================================

  Future<bool> isBookmarked(int topicId) {
    return _bookmarkDao.isBookmarked(topicId);
  }

  Stream<bool> watchIsBookmarked(int topicId) {
    return _bookmarkDao.watchIsBookmarked(topicId);
  }

  // ===========================================================================
  // Create
  // ===========================================================================

  Future<void> addBookmark(int topicId) {
    return _bookmarkDao.addTopicBookmark(topicId);
  }

  // ===========================================================================
  // Delete
  // ===========================================================================

  Future<void> removeBookmark(int topicId) {
    return _bookmarkDao.removeBookmark(topicId);
  }

  Future<void> removeBookmarkById(int bookmarkId) {
    return _bookmarkDao.removeBookmarkById(bookmarkId);
  }

  // ===========================================================================
  // Toggle
  // ===========================================================================

  Future<bool> toggleBookmark(int topicId) {
    return _bookmarkDao.toggleBookmark(topicId);
  }
}