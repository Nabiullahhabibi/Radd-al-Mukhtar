import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';

class TopicTile extends StatelessWidget {
  final Topic topic;
  final VoidCallback? onTap;

  const TopicTile({
    super.key,
    required this.topic,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),
      child: ListTile(
        onTap: onTap,

        leading: CircleAvatar(
          child: Text(
            topic.number,
          ),
        ),

        title: Text(
          topic.titleAr,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(
            top: 6,
          ),
          child: Text(
            topic.titlePs,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
          ),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ),
    );
  }
}