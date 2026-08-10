// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:radd_al_mukhtar/core/router/route_paths.dart';
// import 'package:go_router/go_router.dart';

// import '../providers/chapters_provider.dart';
// import '../widgets/chapter_card.dart';
// import '../widgets/chapters_empty_state.dart';

// class ChaptersPage extends ConsumerWidget {
//   const ChaptersPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final chaptersAsync = ref.watch(chaptersProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text('Chapters')),

//       body: chaptersAsync.when(
//         loading: () {
//           return const Center(child: CircularProgressIndicator());
//         },

//         error: (error, stackTrace) {
//           return _ChaptersErrorState(
//             error: error,
//             onRetry: () {
//               ref.invalidate(chaptersProvider);
//             },
//           );
//         },

//         data: (chapters) {
//           if (chapters.isEmpty) {
//             return const ChaptersEmptyState();
//           }

//           return RefreshIndicator(
//             onRefresh: () async {
//               ref.invalidate(chaptersProvider);

//               await ref.read(chaptersProvider.future);
//             },

//             child: ListView.builder(
//               padding: const EdgeInsets.symmetric(vertical: 12),

//               itemCount: chapters.length,

//               itemBuilder: (context, index) {
//                 final chapter = chapters[index];

//                 return ChapterCard(
//                   chapter: chapter,
//                   onTap: () {
//                     context.push(RoutePaths.topicsForChapter(chapter.id));
//                   },
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class _ChaptersErrorState extends StatelessWidget {
//   final Object error;
//   final VoidCallback onRetry;

//   const _ChaptersErrorState({required this.error, required this.onRetry});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(Icons.error_outline, size: 56, color: theme.colorScheme.error),

//             const SizedBox(height: 16),

//             Text(
//               'Failed to load chapters',
//               textAlign: TextAlign.center,
//               style: theme.textTheme.titleMedium?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 8),

//             Text(
//               error.toString(),
//               textAlign: TextAlign.center,
//               maxLines: 3,
//               overflow: TextOverflow.ellipsis,
//               style: theme.textTheme.bodySmall,
//             ),

//             const SizedBox(height: 20),

//             FilledButton.icon(
//               onPressed: onRetry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Try Again'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:radd_al_mukhtar/core/router/route_paths.dart';
import 'package:radd_al_mukhtar/shared/widgets/app_navigation_drawer.dart';

import '../providers/chapters_provider.dart';
import '../widgets/chapter_card.dart';
import '../widgets/chapters_empty_state.dart';

class ChaptersPage extends ConsumerWidget {
  const ChaptersPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final chaptersAsync = ref.watch(chaptersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapters'),
      ),

      drawer: const AppNavigationDrawer(),

      body: chaptersAsync.when(
        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        error: (error, stackTrace) {
          return _ChaptersErrorState(
            error: error,
            onRetry: () {
              ref.invalidate(chaptersProvider);
            },
          );
        },

        data: (chapters) {
          if (chapters.isEmpty) {
            return const ChaptersEmptyState();
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(chaptersProvider);

              await ref.read(
                chaptersProvider.future,
              );
            },

            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
              ),

              itemCount: chapters.length,

              itemBuilder: (context, index) {
                final chapter = chapters[index];

                return ChapterCard(
                  chapter: chapter,

                  onTap: () {
                    context.push(
                      RoutePaths.topicsForChapter(
                        chapter.id,
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ChaptersErrorState extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const _ChaptersErrorState({
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 56,
              color: theme.colorScheme.error,
            ),

            const SizedBox(height: 16),

            Text(
              'Failed to load chapters',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              error.toString(),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),

            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}