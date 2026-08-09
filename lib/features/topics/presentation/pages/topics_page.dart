import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../providers/topics_provider.dart';
import '../widgets/topic_list.dart';

class TopicsPage extends ConsumerWidget {
  final int chapterId;

  const TopicsPage({
    super.key,
    required this.chapterId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final topicsState = ref.watch(
      topicsControllerProvider(chapterId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Topics',
        ),
      ),

      body: topicsState.when(
        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        error: (error, stackTrace) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Failed to load topics.',
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  FilledButton(
                    onPressed: () {
                      ref
                          .read(
                            topicsControllerProvider(
                              chapterId,
                            ).notifier,
                          )
                          .loadTopics(chapterId);
                    },
                    child: const Text(
                      'Retry',
                    ),
                  ),
                ],
              ),
            ),
          );
        },

        data: (topics) {
          return TopicList(
            topics: topics,

            onTopicTap: (Topic topic) {
              // Reader navigation will be added next.
              debugPrint(
                'Selected topic: ${topic.id}',
              );
            },
          );
        },
      ),
    );
  }
}