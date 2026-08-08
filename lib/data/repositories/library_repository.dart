import '../database/app_database.dart';
import '../database/daos/book_dao.dart';

class LibraryRepository {
  final BookDao _bookDao;

  const LibraryRepository(this._bookDao);

  // ----------------------------------------------------------
  // Books
  // ----------------------------------------------------------

  Future<List<Book>> getBooks() {
    return _bookDao.getBooks();
  }

  Future<Book?> getBook(int id) {
    return _bookDao.getBook(id);
  }

  Stream<List<Book>> watchBooks() {
    return _bookDao.watchBooks();
  }

  Stream<Book?> watchBook(int id) {
    return _bookDao.watchBook(id);
  }
}