import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_paths.dart';
import '../../application/reader_controller.dart';
import '../providers/reader_provider.dart';

class ReaderBottomBar extends ConsumerWidget {
  final int topicId;
  final int chapterId;
  final int sortOrder;

  const ReaderBottomBar({
    super.key,
    required this.topicId,
    required this.chapterId,
    required this.sortOrder,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final controller =
        ref.read(readerControllerProvider);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          12,
          8,
          12,
          12,
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  final previous =
                      await controller.getPreviousTopic(
                    chapterId: chapterId,
                    currentSortOrder: sortOrder,
                  );

                  if (!context.mounted) return;

                  if (previous == null) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'This is the first topic.',
                        ),
                      ),
                    );

                    return;
                  }

                  context.pushReplacement(
                    RoutePaths.readerForTopic(
                      previous.id,
                    ),
                  );
                },
                icon: const Icon(
                  Icons.arrow_back,
                ),
                label: const Text(
                  'Previous',
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: FilledButton.icon(
                onPressed: () async {
                  final next =
                      await controller.getNextTopic(
                    chapterId: chapterId,
                    currentSortOrder: sortOrder,
                  );

                  if (!context.mounted) return;

                  if (next == null) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'This is the last topic.',
                        ),
                      ),
                    );

                    return;
                  }

                  context.pushReplacement(
                    RoutePaths.readerForTopic(
                      next.id,
                    ),
                  );
                },
                icon: const Icon(
                  Icons.arrow_forward,
                ),
                label: const Text(
                  'Next',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}