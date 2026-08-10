import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bookmarks.dart';
import '../tables/topics.dart';
import '../model/bookmark_with_topic.dart';
part 'bookmark_dao.g.dart';

@DriftAccessor(
  tables: [
    Bookmarks,
    Topics,
  ],
)
class BookmarkDao extends DatabaseAccessor<AppDatabase>
    with _$BookmarkDaoMixin {
  BookmarkDao(super.db);

  // ===========================================================================
  // Basic Queries
  // ===========================================================================

  /// Returns all bookmarks ordered by newest first.
  Future<List<Bookmark>> getBookmarks() {
    return (select(bookmarks)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.createdAt),
          ]))
        .get();
  }

  /// Returns a bookmark by its ID.
  Future<Bookmark?> getBookmark(int id) {
    return (select(bookmarks)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  /// Returns the bookmark belonging to a topic.
  Future<Bookmark?> getBookmarkForTopic(int topicId) {
    return (select(bookmarks)
          ..where((tbl) => tbl.topicId.equals(topicId)))
        .getSingleOrNull();
  }

  // ===========================================================================
  // Joined Queries
  // ===========================================================================

  /// Returns bookmarks together with their topics.
  ///
  /// This is used by the BookmarksPage so the UI does not need
  /// to execute a separate query for every bookmark.
  Future<List<BookmarkWithTopic>> getBookmarksWithTopics() async {
    final query = select(bookmarks).join([
      innerJoin(
        topics,
        topics.id.equalsExp(bookmarks.topicId),
      ),
    ])
      ..orderBy([
        OrderingTerm.desc(bookmarks.createdAt),
      ]);

    final rows = await query.get();

    return rows.map((row) {
      return BookmarkWithTopic(
        bookmark: row.readTable(bookmarks),
        topic: row.readTable(topics),
      );
    }).toList();
  }

  /// Watches bookmarks together with their topics.
  ///
  /// The stream automatically updates when bookmarks change.
  Stream<List<BookmarkWithTopic>> watchBookmarksWithTopics() {
    final query = select(bookmarks).join([
      innerJoin(
        topics,
        topics.id.equalsExp(bookmarks.topicId),
      ),
    ])
      ..orderBy([
        OrderingTerm.desc(bookmarks.createdAt),
      ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return BookmarkWithTopic(
          bookmark: row.readTable(bookmarks),
          topic: row.readTable(topics),
        );
      }).toList();
    });
  }

  // ===========================================================================
  // Bookmark State
  // ===========================================================================

  /// Returns true when a topic is bookmarked.
  Future<bool> isBookmarked(int topicId) async {
    final bookmark = await getBookmarkForTopic(topicId);

    return bookmark != null;
  }

  /// Watches whether a topic is bookmarked.
  Stream<bool> watchIsBookmarked(int topicId) {
    return (select(bookmarks)
          ..where((tbl) => tbl.topicId.equals(topicId)))
        .watch()
        .map((items) => items.isNotEmpty);
  }

  // ===========================================================================
  // Create
  // ===========================================================================

  /// Adds a bookmark to a topic.
  ///
  /// The database has a UNIQUE constraint on topicId, so
  /// only one bookmark can exist for a topic.
  Future<void> addTopicBookmark(int topicId) async {
    final exists = await isBookmarked(topicId);

    if (exists) {
      return;
    }

    await into(bookmarks).insert(
      BookmarksCompanion.insert(
        topicId: topicId,
      ),
    );
  }

  // ===========================================================================
  // Delete
  // ===========================================================================

  /// Removes the bookmark belonging to a topic.
  Future<void> removeBookmark(int topicId) async {
    await (delete(bookmarks)
          ..where((tbl) => tbl.topicId.equals(topicId)))
        .go();
  }

  /// Removes a bookmark by its ID.
  Future<void> removeBookmarkById(int bookmarkId) async {
    await (delete(bookmarks)
          ..where((tbl) => tbl.id.equals(bookmarkId)))
        .go();
  }

  // ===========================================================================
  // Toggle
  // ===========================================================================

  /// Toggles the bookmark state.
  ///
  /// Returns:
  /// true  -> topic is now bookmarked
  /// false -> topic is now unbookmarked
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