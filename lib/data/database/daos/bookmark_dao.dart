import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bookmarks.dart';

part 'bookmark_dao.g.dart';

@DriftAccessor(tables: [Bookmarks])
class BookmarkDao extends DatabaseAccessor<AppDatabase>
    with _$BookmarkDaoMixin {
  BookmarkDao(super.db);

  // ===========================================================================
  // Get Bookmarks
  // ===========================================================================

  /// Returns all bookmarks.
  Future<List<Bookmark>> getBookmarks() {
    return (select(
      bookmarks,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)])).get();
  }

  /// Returns a single bookmark by its ID.
  Future<Bookmark?> getBookmark(int id) {
    return (select(
      bookmarks,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  /// Returns the bookmark belonging to a topic, if it exists.
  Future<Bookmark?> getBookmarkForTopic(int topicId) {
    return (select(
      bookmarks,
    )..where((tbl) => tbl.topicId.equals(topicId))).getSingleOrNull();
  }

  // ===========================================================================
  // Watch Bookmarks
  // ===========================================================================

  /// Watches all bookmarks.
  Stream<List<Bookmark>> watchBookmarks() {
    return (select(
      bookmarks,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)])).watch();
  }

  /// Watches whether a particular topic is bookmarked.
  Stream<bool> watchIsBookmarked(int topicId) {
    return (select(bookmarks)..where((tbl) => tbl.topicId.equals(topicId)))
        .watch()
        .map((items) => items.isNotEmpty);
  }

  // ===========================================================================
  // Bookmark State
  // ===========================================================================

  /// Returns true when the topic is bookmarked.
  Future<bool> isBookmarked(int topicId) async {
    final bookmark = await getBookmarkForTopic(topicId);

    return bookmark != null;
  }

  // ===========================================================================
  // Create
  // ===========================================================================

  /// Adds a bookmark for a topic.
  ///
  /// If the topic is already bookmarked, nothing is inserted.
  Future<void> addTopicBookmark(int topicId) async {
    final alreadyBookmarked = await isBookmarked(topicId);

    if (alreadyBookmarked) {
      return;
    }

    await into(bookmarks).insert(BookmarksCompanion.insert(topicId: topicId));
  }

  // ===========================================================================
  // Delete
  // ===========================================================================

  /// Removes the bookmark belonging to a topic.
  Future<void> removeBookmark(int topicId) async {
    await (delete(bookmarks)..where((tbl) => tbl.topicId.equals(topicId))).go();
  }

  // ===========================================================================
  // Toggle
  // ===========================================================================

  /// Toggles the bookmark state of a topic.
  ///
  /// Returns the new bookmark state:
  ///
  /// true  -> bookmarked
  /// false -> not bookmarked
  Future<bool> toggleBookmark(int topicId) async {
    final bookmarked = await isBookmarked(topicId);

    if (bookmarked) {
      await removeBookmark(topicId);
      return false;
    }

    await addTopicBookmark(topicId);
    return true;
  }
}
