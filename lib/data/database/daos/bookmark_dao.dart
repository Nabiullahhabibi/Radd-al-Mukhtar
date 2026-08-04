import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bookmarks.dart';

part 'bookmark_dao.g.dart';

@DriftAccessor(
  tables: [
    Bookmarks,
  ],
)
class BookmarkDao extends DatabaseAccessor<AppDatabase>
    with _$BookmarkDaoMixin {
  BookmarkDao(super.db);

  Future<List<Bookmark>> getBookmarks() {
    return select(bookmarks).get();
  }

  Future<bool> isBookmarked(int topicId) async {
    final result = await (select(bookmarks)
          ..where((b) => b.topicId.equals(topicId)))
        .getSingleOrNull();

    return result != null;
  }

  Future<void> addBookmark(int topicId) async {
    await into(bookmarks).insert(
      BookmarksCompanion.insert(
        topicId: topicId,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> removeBookmark(int topicId) async {
    await (delete(bookmarks)
          ..where((b) => b.topicId.equals(topicId)))
        .go();
  }

  Future<void> toggleBookmark(int topicId) async {
    if (await isBookmarked(topicId)) {
      await removeBookmark(topicId);
    } else {
      await addBookmark(topicId);
    }
  }
}