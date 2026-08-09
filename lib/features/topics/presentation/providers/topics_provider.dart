import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/repository_provider.dart';
import '../../application/topics_controller.dart';

final topicsControllerProvider = StateNotifierProvider.autoDispose
    .family<TopicsController, AsyncValue<List<Topic>>, int>(
  (ref, chapterId) {
    final repository = ref.watch(
      topicsRepositoryProvider,
    );

    final controller = TopicsController(
      repository,
    );

    controller.loadTopics(chapterId);

    return controller;
  },
);