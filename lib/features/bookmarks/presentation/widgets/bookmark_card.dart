import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';

class BookmarkCard extends StatelessWidget {
  final Topic topic;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const BookmarkCard({
    super.key,
    required this.topic,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(
                Icons.bookmark,
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      topic.number,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      topic.titleAr,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.rtl,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      topic.titlePs,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium,
                    ),
                  ],
                ),
              ),

              IconButton(
                tooltip: 'Remove bookmark',
                onPressed: onRemove,
                icon: const Icon(
                  Icons.bookmark_remove_outlined,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}