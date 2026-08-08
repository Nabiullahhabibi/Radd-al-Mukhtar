// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic_dao.dart';

// ignore_for_file: type=lint
mixin _$TopicDaoMixin on DatabaseAccessor<AppDatabase> {
  $BooksTable get books => attachedDatabase.books;
  $ChaptersTable get chapters => attachedDatabase.chapters;
  $TopicsTable get topics => attachedDatabase.topics;
  TopicDaoManager get managers => TopicDaoManager(this);
}

class TopicDaoManager {
  final _$TopicDaoMixin _db;
  TopicDaoManager(this._db);
  $$BooksTableTableManager get books =>
      $$BooksTableTableManager(_db.attachedDatabase, _db.books);
  $$ChaptersTableTableManager get chapters =>
      $$ChaptersTableTableManager(_db.attachedDatabase, _db.chapters);
  $$TopicsTableTableManager get topics =>
      $$TopicsTableTableManager(_db.attachedDatabase, _db.topics);
}
