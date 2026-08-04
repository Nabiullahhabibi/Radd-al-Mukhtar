import '../database/daos/library_dao.dart';

class LibraryRepository {
  final LibraryDao _dao;

  const LibraryRepository(this._dao);

  Future<List<Book>> getBooks() {
    return _dao.getBooks();
  }

  Future<Book?> getBook(int id) {
    return _dao.getBook(id);
  }

  Future<List<Chapter>> getChapters(int bookId) {
    return _dao.getChapters(bookId);
  }

  Future<List<Topic>> getTopics(int chapterId) {
    return _dao.getTopics(chapterId);
  }
}