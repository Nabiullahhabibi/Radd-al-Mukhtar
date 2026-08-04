// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reader_dao.dart';

// ignore_for_file: type=lint
mixin _$ReaderDaoMixin on DatabaseAccessor<AppDatabase> {
  $BooksTable get books => attachedDatabase.books;
  $ChaptersTable get chapters => attachedDatabase.chapters;
  $TopicsTable get topics => attachedDatabase.topics;
  $ReferencesTable get references => attachedDatabase.references;
  ReaderDaoManager get managers => ReaderDaoManager(this);
}

class ReaderDaoManager {
  final _$ReaderDaoMixin _db;
  ReaderDaoManager(this._db);
  $$BooksTableTableManager get books =>
      $$BooksTableTableManager(_db.attachedDatabase, _db.books);
  $$ChaptersTableTableManager get chapters =>
      $$ChaptersTableTableManager(_db.attachedDatabase, _db.chapters);
  $$TopicsTableTableManager get topics =>
      $$TopicsTableTableManager(_db.attachedDatabase, _db.topics);
  $$ReferencesTableTableManager get references =>
      $$ReferencesTableTableManager(_db.attachedDatabase, _db.references);
}
