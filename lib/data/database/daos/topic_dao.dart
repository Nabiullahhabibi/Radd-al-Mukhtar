import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/topics.dart';

part 'topic_dao.g.dart';

@DriftAccessor(tables: [Topics])
class TopicDao extends DatabaseAccessor<AppDatabase> with _$TopicDaoMixin {
  TopicDao(super.db);

  // ===========================================================================
  // Get Topics
  // ===========================================================================

  /// Returns all topics belonging to a chapter.
  ///
  /// Topics are returned in their defined reading order.
  Future<List<Topic>> getTopics(int chapterId) {
    return (select(topics)
          ..where((tbl) => tbl.chapterId.equals(chapterId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)]))
        .get();
  }

  /// Returns a single topic.
  Future<Topic?> getTopic(int topicId) {
    return (select(
      topics,
    )..where((tbl) => tbl.id.equals(topicId))).getSingleOrNull();
  }

  // ===========================================================================
  // Watch Topics
  // ===========================================================================

  /// Watches all topics belonging to a chapter.
  Stream<List<Topic>> watchTopics(int chapterId) {
    return (select(topics)
          ..where((tbl) => tbl.chapterId.equals(chapterId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)]))
        .watch();
  }

  /// Watches a single topic.
  Stream<Topic?> watchTopic(int topicId) {
    return (select(
      topics,
    )..where((tbl) => tbl.id.equals(topicId))).watchSingleOrNull();
  }

 // ===========================================================================
  // Search
  // ===========================================================================

  /// Searches topics by number, titles and content.
  ///
  /// Searches:
  /// - Topic number
  /// - Arabic title
  /// - Pashto title
  /// - Arabic content
  /// - Pashto content
  ///
  /// Results are ordered by chapter and topic reading order.
  Future<List<Topic>> searchTopics(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      return [];
    }

    return (select(topics)
          ..where(
            (tbl) =>
                tbl.number.contains(normalizedQuery) |
                tbl.titleAr.contains(normalizedQuery) |
                tbl.titlePs.contains(normalizedQuery) |
                tbl.contentAr.contains(normalizedQuery) |
                tbl.contentPs.contains(normalizedQuery),
          )
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.chapterId),
            (tbl) => OrderingTerm.asc(tbl.sortOrder),
          ]))
        .get();
  }

  /// Watches search results.
  ///
  /// Useful if you want the UI to react automatically when
  /// the underlying topics table changes.
  Stream<List<Topic>> watchSearchTopics(String query) {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      return Stream.value([]);
    }

    return (select(topics)
          ..where(
            (tbl) =>
                tbl.number.contains(normalizedQuery) |
                tbl.titleAr.contains(normalizedQuery) |
                tbl.titlePs.contains(normalizedQuery) |
                tbl.contentAr.contains(normalizedQuery) |
                tbl.contentPs.contains(normalizedQuery),
          )
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.chapterId),
            (tbl) => OrderingTerm.asc(tbl.sortOrder),
          ]))
        .watch();
  }
  
  // ===========================================================================
  // Previous Topic
  // ===========================================================================

  /// Returns the topic immediately before the current topic.
  ///
  /// Returns null when the current topic is the first topic.
  Future<Topic?> getPreviousTopic({
    required int chapterId,
    required int currentSortOrder,
  }) {
    return (select(topics)
          ..where(
            (tbl) =>
                tbl.chapterId.equals(chapterId) &
                tbl.sortOrder.isSmallerThanValue(currentSortOrder),
          )
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.sortOrder)])
          ..limit(1))
        .getSingleOrNull();
  }

  // ===========================================================================
  // Next Topic
  // ===========================================================================

  /// Returns the topic immediately after the current topic.
  ///
  /// Returns null when the current topic is the last topic.
  Future<Topic?> getNextTopic({
    required int chapterId,
    required int currentSortOrder,
  }) {
    return (select(topics)
          ..where(
            (tbl) =>
                tbl.chapterId.equals(chapterId) &
                tbl.sortOrder.isBiggerThanValue(currentSortOrder),
          )
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)])
          ..limit(1))
        .getSingleOrNull();
  }

  // ===========================================================================
  // First / Last Topic
  // ===========================================================================

  /// Returns the first topic of a chapter.
  Future<Topic?> getFirstTopic(int chapterId) {
    return (select(topics)
          ..where((tbl) => tbl.chapterId.equals(chapterId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Returns the last topic of a chapter.
  Future<Topic?> getLastTopic(int chapterId) {
    return (select(topics)
          ..where((tbl) => tbl.chapterId.equals(chapterId))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.sortOrder)])
          ..limit(1))
        .getSingleOrNull();
  }
}
