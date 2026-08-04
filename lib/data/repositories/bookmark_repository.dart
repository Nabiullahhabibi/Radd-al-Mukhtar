import '../database/daos/bookmark_dao.dart';

class BookmarkRepository {
  final BookmarkDao _dao;

  const BookmarkRepository(this._dao);

  Future<List<Bookmark>> getBookmarks() {
    return _dao.getBookmarks();
  }

  Future<bool> isBookmarked(int topicId) {
    return _dao.isBookmarked(topicId);
  }

  Future<void> addBookmark(int topicId) {
    return _dao.addBookmark(topicId);
  }

  Future<void> removeBookmark(int topicId) {
    return _dao.removeBookmark(topicId);
  }

  Future<void> toggleBookmark(int topicId) {
    return _dao.toggleBookmark(topicId);
  }
}