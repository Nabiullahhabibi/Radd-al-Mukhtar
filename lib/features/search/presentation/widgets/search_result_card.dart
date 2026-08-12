import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';

class SearchResultCard extends StatelessWidget {
  final Topic topic;
  final VoidCallback onTap;

  const SearchResultCard({
    super.key,
    required this.topic,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final pageText = topic.startPage == topic.endPage
        ? 'Page ${topic.startPage}'
        : 'Pages ${topic.startPage}–${topic.endPage}';

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),

      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,

            children: [
              Row(
                children: [
                  Text(
                    'Topic ${topic.number}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color:
                          theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    pageText,
                    style:
                        theme.textTheme.bodySmall,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                topic.titleAr,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontFamily: 'Amiri',
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                topic.titlePs,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontFamily: 'NotoSansArabic',
                ),
              ),

              const SizedBox(height: 12),

              Text(
                _preview(topic.contentPs),
                textDirection: TextDirection.rtl,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),

              const SizedBox(height: 12),

              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _preview(String content) {
    final normalized =
        content.replaceAll(RegExp(r'\s+'), ' ').trim();

    if (normalized.length <= 160) {
      return normalized;
    }

    return '${normalized.substring(0, 160)}...';
  }
}