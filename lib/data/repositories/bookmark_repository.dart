import '../database/app_database.dart';
import '../database/daos/bookmark_dao.dart';

class BookmarkRepository {
  final BookmarkDao _bookmarkDao;

  const BookmarkRepository(this._bookmarkDao);

  // ===========================================================================
  // Bookmarks
  // ===========================================================================

  /// Returns all bookmarks.
  Future<List<Bookmark>> getBookmarks() {
    return _bookmarkDao.getBookmarks();
  }

  /// Returns a bookmark by its ID.
  Future<Bookmark?> getBookmark(int id) {
    return _bookmarkDao.getBookmark(id);
  }

  /// Returns the bookmark belonging to a topic.
  Future<Bookmark?> getBookmarkForTopic(int topicId) {
    return _bookmarkDao.getBookmarkForTopic(topicId);
  }

  // ===========================================================================
  // Watch
  // ===========================================================================

  /// Watches all bookmarks.
  Stream<List<Bookmark>> watchBookmarks() {
    return _bookmarkDao.watchBookmarks();
  }

  /// Watches whether a topic is bookmarked.
  Stream<bool> watchIsBookmarked(int topicId) {
    return _bookmarkDao.watchIsBookmarked(topicId);
  }

  // ===========================================================================
  // Bookmark State
  // ===========================================================================

  /// Returns true when the topic is bookmarked.
  Future<bool> isBookmarked(int topicId) {
    return _bookmarkDao.isBookmarked(topicId);
  }

  // ===========================================================================
  // Create
  // ===========================================================================

  /// Adds a bookmark to a topic.
  Future<void> addBookmark(int topicId) {
    return _bookmarkDao.addTopicBookmark(topicId);
  }

  // ===========================================================================
  // Delete
  // ===========================================================================

  /// Removes a bookmark from a topic.
  Future<void> removeBookmark(int topicId) {
    return _bookmarkDao.removeBookmark(topicId);
  }

  // ===========================================================================
  // Toggle
  // ===========================================================================

  /// Toggles the bookmark state.
  ///
  /// Returns:
  /// - true  → topic is now bookmarked
  /// - false → topic is now unbookmarked
  Future<bool> toggleBookmark(int topicId) {
    return _bookmarkDao.toggleBookmark(topicId);
  }
}