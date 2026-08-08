import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/books.dart';

part 'book_dao.g.dart';

@DriftAccessor(tables: [Books])

class BookDao extends DatabaseAccessor<AppDatabase>
    with _$BookDaoMixin {
  BookDao(super.db);

  Future<List<Book>> getBooks() {
    return select(books).get();
  }

  Future<Book?> getBook(int id) {
    return (select(books)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Stream<List<Book>> watchBooks() {
    return select(books).watch();
  }

  Stream<Book?> watchBook(int id) {
    return (select(books)
          ..where((tbl) => tbl.id.equals(id)))
        .watchSingleOrNull();
  }
}