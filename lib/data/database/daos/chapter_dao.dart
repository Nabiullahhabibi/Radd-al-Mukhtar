import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/chapters.dart';

part 'chapter_dao.g.dart';

@DriftAccessor(
  tables: [
    Chapters,
  ],
)
class ChapterDao extends DatabaseAccessor<AppDatabase>
    with _$ChapterDaoMixin {
  ChapterDao(super.db);

  // ----------------------------------------------------------
  // Chapters
  // ----------------------------------------------------------

  /// Get all chapters belonging to a specific book.
  ///
  /// Chapters are always returned in their defined sort order.
  Future<List<Chapter>> getChapters(int bookId) {
    return (select(chapters)
          ..where(
            (tbl) => tbl.bookId.equals(bookId),
          )
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.sortOrder,
                ),
          ]))
        .get();
  }

  /// Get a single chapter by ID.
  Future<Chapter?> getChapter(int id) {
    return (select(chapters)
          ..where(
            (tbl) => tbl.id.equals(id),
          ))
        .getSingleOrNull();
  }

  /// Watch all chapters belonging to a specific book.
  Stream<List<Chapter>> watchChapters(int bookId) {
    return (select(chapters)
          ..where(
            (tbl) => tbl.bookId.equals(bookId),
          )
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.sortOrder,
                ),
          ]))
        .watch();
  }

  /// Watch a single chapter by ID.
  Stream<Chapter?> watchChapter(int id) {
    return (select(chapters)
          ..where(
            (tbl) => tbl.id.equals(id),
          ))
        .watchSingleOrNull();
  }
}