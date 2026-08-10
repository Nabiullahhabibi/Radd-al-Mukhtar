import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../../data/repositories/reader_repository.dart';
import '../../../../providers/repository_provider.dart';
import '../../application/reader_controller.dart';

// -----------------------------------------------------------------------------
// Reader Controller
// -----------------------------------------------------------------------------

final readerControllerProvider =
    Provider<ReaderController>((ref) {
  final repository =
      ref.watch(readerRepositoryProvider);

  return ReaderController(repository);
});

// -----------------------------------------------------------------------------
// Topic
// -----------------------------------------------------------------------------

final readerTopicProvider =
    FutureProvider.family<Topic?, int>((ref, topicId) async {
  final controller =
      ref.watch(readerControllerProvider);

  return controller.getTopic(topicId);
});

// -----------------------------------------------------------------------------
// Watch Topic
// -----------------------------------------------------------------------------

final readerTopicStreamProvider =
    StreamProvider.family<Topic?, int>((ref, topicId) {
  final controller =
      ref.watch(readerControllerProvider);

  return controller.watchTopic(topicId);
});

// -----------------------------------------------------------------------------
// Bookmark
// -----------------------------------------------------------------------------
// this is use only to look once it is not use to update continously
// final readerBookmarkProvider =
//     FutureProvider.family<bool, int>((ref, topicId) async {
//   final controller =
//       ref.watch(readerControllerProvider);

//   return controller.isBookmarked(topicId);
// });

final readerBookmarkProvider =
    StreamProvider.family<bool, int>((ref, topicId) {
  final controller =
      ref.watch(readerControllerProvider);

  return controller.watchIsBookmarked(topicId);
});