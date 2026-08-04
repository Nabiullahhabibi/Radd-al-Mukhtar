import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/daos/library_dao.dart';
import '../data/database/daos/reader_dao.dart';
import '../data/database/daos/bookmark_dao.dart';
import '../data/database/daos/settings_dao.dart';

import '../data/repositories/library_repository.dart';
import '../data/repositories/reader_repository.dart';
import '../data/repositories/bookmark_repository.dart';
import '../data/repositories/settings_repository.dart';

import 'database_provider.dart';


// ------------------------------------------------------------
// DAO Providers
// ------------------------------------------------------------


final libraryDaoProvider = Provider<LibraryDao>((ref) {

  final database = ref.watch(databaseProvider);

  return LibraryDao(database);

});



final readerDaoProvider = Provider<ReaderDao>((ref) {

  final database = ref.watch(databaseProvider);

  return ReaderDao(database);

});



final bookmarkDaoProvider = Provider<BookmarkDao>((ref) {

  final database = ref.watch(databaseProvider);

  return BookmarkDao(database);

});



final settingsDaoProvider = Provider<SettingsDao>((ref) {

  final database = ref.watch(databaseProvider);

  return SettingsDao(database);

});



// ------------------------------------------------------------
// Repository Providers
// ------------------------------------------------------------


final libraryRepositoryProvider =
    Provider<LibraryRepository>((ref) {

  final dao = ref.watch(libraryDaoProvider);

  return LibraryRepository(dao);

});



final readerRepositoryProvider =
    Provider<ReaderRepository>((ref) {

  final dao = ref.watch(readerDaoProvider);

  return ReaderRepository(dao);

});



final bookmarkRepositoryProvider =
    Provider<BookmarkRepository>((ref) {

  final dao = ref.watch(bookmarkDaoProvider);

  return BookmarkRepository(dao);

});



final settingsRepositoryProvider =
    Provider<SettingsRepository>((ref) {

  final dao = ref.watch(settingsDaoProvider);

  return SettingsRepository(dao);

});