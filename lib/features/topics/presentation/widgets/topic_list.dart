import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import 'topic_tile.dart';

class TopicList extends StatelessWidget {
  final List<Topic> topics;
  final ValueChanged<Topic>? onTopicTap;

  const TopicList({
    super.key,
    required this.topics,
    this.onTopicTap,
  });

  @override
  Widget build(BuildContext context) {
    if (topics.isEmpty) {
      return const Center(
        child: Text(
          'No topics available.',
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      itemCount: topics.length,
      itemBuilder: (context, index) {
        final topic = topics[index];

        return TopicTile(
          topic: topic,
          onTap: onTopicTap == null
              ? null
              : () => onTopicTap!(topic),
        );
      },
    );
  }
}