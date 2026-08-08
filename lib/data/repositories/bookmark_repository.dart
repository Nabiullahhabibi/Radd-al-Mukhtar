import '../database/app_database.dart';
import '../database/daos/bookmark_dao.dart';

class BookmarkRepository {
  final BookmarkDao _bookmarkDao;

  const BookmarkRepository(this._bookmarkDao);

  // ----------------------------------------------------------
  // Bookmarks
  // ----------------------------------------------------------

  Future<List<Bookmark>> getBookmarks() {
    return _bookmarkDao.getBookmarks();
  }

  Future<void> addBookmark(
    BookmarksCompanion bookmark,
  ) {
    return _bookmarkDao.addBookmark(bookmark);
  }

  Future<void> removeBookmark(int topicId) {
    return _bookmarkDao.removeBookmark(topicId);
  }

  Future<bool> isBookmarked(int topicId) {
    return _bookmarkDao.isBookmarked(topicId);
  }
}