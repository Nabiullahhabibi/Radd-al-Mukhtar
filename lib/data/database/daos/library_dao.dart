import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/books.dart';
import '../tables/chapters.dart';
import '../tables/topics.dart';

part 'library_dao.g.dart';

@DriftAccessor(
  tables: [
    Books,
    Chapters,
    Topics,
  ],
)
class LibraryDao extends DatabaseAccessor<AppDatabase>
    with _$LibraryDaoMixin {
  LibraryDao(super.db);

  // --------------------------------------------------------
  // Books
  // --------------------------------------------------------

  Future<List<Book>> getBooks() {
    return select(books).get();
  }

  Future<Book?> getBook(int id) {
    return (select(books)..where((b) => b.id.equals(id)))
        .getSingleOrNull();
  }

  // --------------------------------------------------------
  // Chapters
  // --------------------------------------------------------

  Future<List<Chapter>> getChapters(int bookId) {
    return (select(chapters)
          ..where((c) => c.bookId.equals(bookId))
          ..orderBy([
            (c) => OrderingTerm.asc(c.sortOrder),
          ]))
        .get();
  }

  // --------------------------------------------------------
  // Topics
  // --------------------------------------------------------

  Future<List<Topic>> getTopics(int chapterId) {
    return (select(topics)
          ..where((t) => t.chapterId.equals(chapterId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .get();
  }
}