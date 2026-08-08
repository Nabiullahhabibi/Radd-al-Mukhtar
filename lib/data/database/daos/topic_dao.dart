import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/topics.dart';

part 'topic_dao.g.dart';

@DriftAccessor(tables: [Topics])
class TopicDao extends DatabaseAccessor<AppDatabase>
    with _$TopicDaoMixin {
  TopicDao(super.db);

  Future<List<Topic>> getTopics(int chapterId) {
    return (select(topics)
          ..where((tbl) => tbl.chapterId.equals(chapterId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .get();
  }

  Future<Topic?> getTopic(int id) {
    return (select(topics)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Stream<List<Topic>> watchTopics(int chapterId) {
    return (select(topics)
          ..where((tbl) => tbl.chapterId.equals(chapterId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .watch();
  }
}