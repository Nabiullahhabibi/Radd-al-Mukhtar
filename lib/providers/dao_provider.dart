import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/daos/book_dao.dart';
import '../data/database/daos/chapter_dao.dart';
import '../data/database/daos/topic_dao.dart';
import '../data/database/daos/bookmark_dao.dart';
import '../data/database/daos/settings_dao.dart';

import 'database_provider.dart';

// ------------------------------------------------------------
// Book DAO
// ------------------------------------------------------------

final bookDaoProvider = Provider<BookDao>((ref) {
  return BookDao(ref.watch(databaseProvider));
});

// ------------------------------------------------------------
// Chapter DAO
// ------------------------------------------------------------

final chapterDaoProvider = Provider<ChapterDao>((ref) {
  return ChapterDao(ref.watch(databaseProvider));
});

// ------------------------------------------------------------
// Topic DAO
// ------------------------------------------------------------

final topicDaoProvider = Provider<TopicDao>((ref) {
  return TopicDao(ref.watch(databaseProvider));
});

// ------------------------------------------------------------
// Bookmark DAO
// ------------------------------------------------------------

final bookmarkDaoProvider = Provider<BookmarkDao>((ref) {
  return BookmarkDao(ref.watch(databaseProvider));
});

// ------------------------------------------------------------
// Settings DAO
// ------------------------------------------------------------

final settingsDaoProvider = Provider<SettingsDao>((ref) {
  return SettingsDao(ref.watch(databaseProvider));
});