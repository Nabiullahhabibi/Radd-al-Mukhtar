import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/references.dart';
import '../tables/topics.dart';

part 'reader_dao.g.dart';

@DriftAccessor(
  tables: [
    Topics,
    References,
  ],
)
class ReaderDao extends DatabaseAccessor<AppDatabase>
    with _$ReaderDaoMixin {
  ReaderDao(super.db);

  Future<Topic?> getTopic(int id) {
    return (select(topics)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<Reference>> getReferences(int topicId) {
    return (select(references)
          ..where((r) => r.topicId.equals(topicId)))
        .get();
  }

  Future<Topic?> getPreviousTopic(int id) {
    return (select(topics)
          ..where((t) => t.id.isSmallerThanValue(id))
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<Topic?> getNextTopic(int id) {
    return (select(topics)
          ..where((t) => t.id.isBiggerThanValue(id))
          ..orderBy([
            (t) => OrderingTerm.asc(t.id),
          ])
          ..limit(1))
        .getSingleOrNull();
  }
}