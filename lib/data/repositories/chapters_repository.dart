import '../database/app_database.dart';
import '../database/daos/chapter_dao.dart';

class ChaptersRepository {
  final ChapterDao _chapterDao;

  const ChaptersRepository(this._chapterDao);

  // ----------------------------------------------------------
  // Chapters
  // ----------------------------------------------------------

  /// Get all chapters belonging to a specific book.
  Future<List<Chapter>> getChapters(int bookId) {
    return _chapterDao.getChapters(bookId);
  }

  /// Get a single chapter by ID.
  Future<Chapter?> getChapter(int id) {
    return _chapterDao.getChapter(id);
  }

  /// Watch all chapters belonging to a specific book.
  Stream<List<Chapter>> watchChapters(int bookId) {
    return _chapterDao.watchChapters(bookId);
  }

  /// Watch a single chapter by ID.
  Stream<Chapter?> watchChapter(int id) {
    return _chapterDao.watchChapter(id);
  }
}