import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/library_repository.dart';
import '../data/repositories/chapters_repository.dart';
import '../data/repositories/topics_repository.dart';
import '../data/repositories/reader_repository.dart';
import '../data/repositories/bookmark_repository.dart';
import '../data/repositories/settings_repository.dart';

import 'dao_provider.dart';

// ------------------------------------------------------------
// Library
// ------------------------------------------------------------

final libraryRepositoryProvider =
    Provider<LibraryRepository>((ref) {
  return LibraryRepository(
    ref.watch(bookDaoProvider),
  );
});

// ------------------------------------------------------------
// Chapters
// ------------------------------------------------------------

final chaptersRepositoryProvider =
    Provider<ChaptersRepository>((ref) {
  return ChaptersRepository(
    ref.watch(chapterDaoProvider),
  );
});

// ------------------------------------------------------------
// Topics
// ------------------------------------------------------------

final topicsRepositoryProvider =
    Provider<TopicsRepository>((ref) {
  return TopicsRepository(
    ref.watch(topicDaoProvider),
  );
});

// ------------------------------------------------------------
// Reader
// ------------------------------------------------------------

final readerRepositoryProvider =
    Provider<ReaderRepository>((ref) {
  return ReaderRepository(
    topicDao: ref.watch(topicDaoProvider),
    bookmarkDao: ref.watch(bookmarkDaoProvider),
  );
});
// ------------------------------------------------------------
// Bookmark
// ------------------------------------------------------------

final bookmarkRepositoryProvider =
    Provider<BookmarkRepository>((ref) {
  return BookmarkRepository(
    ref.watch(bookmarkDaoProvider),
  );
});

// ------------------------------------------------------------
// Settings
// ------------------------------------------------------------

final settingsRepositoryProvider =
    Provider<SettingsRepository>((ref) {
  return SettingsRepository(
    ref.watch(settingsDaoProvider),
  );
});