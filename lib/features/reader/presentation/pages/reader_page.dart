import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/reader_provider.dart';
import '../../../settings/presentation/providers/settings_provider.dart';

import '../widgets/arabic_content.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/pashto_content.dart';
import '../widgets/reader_bottom_bar.dart';

class ReaderPage extends ConsumerWidget {
  final int topicId;

  const ReaderPage({super.key, required this.topicId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topicAsync = ref.watch(readerTopicProvider(topicId));

    // final settingsAsync = ref.watch(
    //   settingsControllerProvider,
    // );

    final fontSize = ref.watch(readerFontSizeProvider);
    return Scaffold(
      appBar: AppBar(
        title: topicAsync.when(
          loading: () => const Text('Reader'),

          error: (_, __) => const Text('Reader'),

          data: (topic) {
            if (topic == null) {
              return const Text('Reader');
            }

            return Text(topic.titleAr);
          },
        ),

        actions: [BookmarkButton(topicId: topicId)],
      ),

      body: topicAsync.when(
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },

        error: (error, stackTrace) {
          return _ReaderError(error: error);
        },

        data: (topic) {
          if (topic == null) {
            return const _TopicNotFound();
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 24,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,

                    children: [
                      // ------------------------------------------------
                      // Topic Header
                      // ------------------------------------------------
                      _TopicHeader(
                        number: topic.number,
                        titleAr: topic.titleAr,
                        titlePs: topic.titlePs,
                        startPage: topic.startPage,
                        endPage: topic.endPage,
                      ),

                      const SizedBox(height: 32),

                      // ------------------------------------------------
                      // Arabic
                      // ------------------------------------------------
                      ArabicContent(
                        content: topic.contentAr,
                        fontSize: fontSize,
                      ),

                      const SizedBox(height: 32),

                      const Divider(),

                      const SizedBox(height: 32),

                      // ------------------------------------------------
                      // Pashto
                      // ------------------------------------------------
                      PashtoContent(
                        content: topic.contentPs,
                        fontSize: fontSize,
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),

              ReaderBottomBar(
                topicId: topic.id,
                chapterId: topic.chapterId,
                sortOrder: topic.sortOrder,
              ),
            ],
          );
        },

        // return settingsAsync.when(
        //   loading: () {
        //     return const Center(
        //       child: CircularProgressIndicator(),
        //     );
        //   },

        //   error: (error, stackTrace) {
        //     return _ReaderError(
        //       error: error,
        //     );
        //   },

        //   data: (settings) {
        //     final fontSize =
        //         settings.readerFontSize;

        //     return Column(
        //       children: [
        //         Expanded(
        //           child: SingleChildScrollView(
        //             padding: const EdgeInsets.symmetric(
        //               horizontal: 20,
        //               vertical: 24,
        //             ),

        //             child: Column(
        //               crossAxisAlignment:
        //                   CrossAxisAlignment.stretch,

        //               children: [
        //                 // ------------------------------------------------
        //                 // Topic Header
        //                 // ------------------------------------------------

        //                 _TopicHeader(
        //                   number: topic.number,
        //                   titleAr: topic.titleAr,
        //                   titlePs: topic.titlePs,
        //                   startPage: topic.startPage,
        //                   endPage: topic.endPage,
        //                 ),

        //                 const SizedBox(
        //                   height: 32,
        //                 ),

        //                 // ------------------------------------------------
        //                 // Arabic
        //                 // ------------------------------------------------

        //                 ArabicContent(
        //                   content: topic.contentAr,
        //                   fontSize: fontSize,
        //                 ),

        //                 const SizedBox(
        //                   height: 32,
        //                 ),

        //                 const Divider(),

        //                 const SizedBox(
        //                   height: 32,
        //                 ),

        //                 // ------------------------------------------------
        //                 // Pashto
        //                 // ------------------------------------------------

        //                 PashtoContent(
        //                   content: topic.contentPs,
        //                   fontSize: fontSize,
        //                 ),

        //                 const SizedBox(
        //                   height: 40,
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ),

        //         ReaderBottomBar(
        //           topicId: topic.id,
        //           chapterId: topic.chapterId,
        //           sortOrder: topic.sortOrder,
        //         ),
        //       ],
        //     );
        //   },
        // );
      ),
    );
  }
}
// =============================================================================
// Topic Header
// =============================================================================

class _TopicHeader extends StatelessWidget {
  final String number;
  final String titleAr;
  final String titlePs;
  final int startPage;
  final int endPage;

  const _TopicHeader({
    required this.number,
    required this.titleAr,
    required this.titlePs,
    required this.startPage,
    required this.endPage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final pageText = startPage == endPage
        ? 'Page $startPage'
        : 'Pages $startPage–$endPage';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Topic $number',
          style: theme.textTheme.labelLarge,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 12),

        Text(
          titleAr,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontFamily: 'Amiri',
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          titlePs,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            fontFamily: 'NotoSansArabic',
          ),
        ),

        const SizedBox(height: 12),

        Text(
          pageText,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}

// =============================================================================
// Error
// =============================================================================

class _ReaderError extends StatelessWidget {
  final Object error;

  const _ReaderError({required this.error});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'Unable to load this topic.\n\n$error',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

// =============================================================================
// Not Found
// =============================================================================

class _TopicNotFound extends StatelessWidget {
  const _TopicNotFound();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Topic not found.'));
  }
}
