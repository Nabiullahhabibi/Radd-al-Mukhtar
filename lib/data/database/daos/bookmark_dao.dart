import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bookmarks.dart';

part 'bookmark_dao.g.dart';

@DriftAccessor(tables: [Bookmarks])
class BookmarkDao extends DatabaseAccessor<AppDatabase>
    with _$BookmarkDaoMixin {
  BookmarkDao(super.db);

  Future<List<Bookmark>> getBookmarks() {
    return select(bookmarks).get();
  }

  Future<void> addBookmark(
    BookmarksCompanion bookmark,
  ) {
    return into(bookmarks).insert(bookmark);
  }

  Future<void> removeBookmark(int topicId) {
    return (delete(bookmarks)
          ..where((tbl) => tbl.topicId.equals(topicId)))
        .go();
  }

  Future<bool> isBookmarked(int topicId) async {
    final bookmark = await (select(bookmarks)
          ..where((tbl) => tbl.topicId.equals(topicId)))
        .getSingleOrNull();

    return bookmark != null;
  }
}