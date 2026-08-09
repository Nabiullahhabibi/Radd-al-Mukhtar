import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../data/repositories/topics_repository.dart';

class TopicsController extends StateNotifier<AsyncValue<List<Topic>>> {
  final TopicsRepository _repository;

  TopicsController(this._repository)
      : super(const AsyncValue.loading());

  // ----------------------------------------------------------
  // Load Topics
  // ----------------------------------------------------------

  Future<void> loadTopics(int chapterId) async {
    state = const AsyncValue.loading();

    try {
      final topics = await _repository.getTopics(chapterId);

      state = AsyncValue.data(topics);
    } catch (error, stackTrace) {
      state = AsyncValue.error(
        error,
        stackTrace,
      );
    }
  }

  // ----------------------------------------------------------
  // Watch Topics
  // ----------------------------------------------------------

  void watchTopics(int chapterId) {
    state = const AsyncValue.loading();

    final stream = _repository.watchTopics(chapterId);

    stream.listen(
      (topics) {
        state = AsyncValue.data(topics);
      },
      onError: (Object error, StackTrace stackTrace) {
        state = AsyncValue.error(
          error,
          stackTrace,
        );
      },
    );
  }
}