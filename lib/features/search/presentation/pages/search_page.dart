import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_paths.dart';
import '../providers/search_provider.dart';
import '../widgets/search_empty_state.dart';
import '../widgets/search_error_state.dart';
import '../widgets/search_field.dart';
import '../widgets/search_initial_state.dart';
import '../widgets/search_result_card.dart';
import '../../application/search_controller.dart';

class SearchPage extends ConsumerWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchState = ref.watch(searchControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),

      body: Column(
        children: [
          // ===============================================================
          // Search field
          // ===============================================================
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: SearchField(),
          ),

          // ===============================================================
          // Results
          // ===============================================================
          Expanded(
            child: _SearchBody(
              state: searchState,
              onRetry: () {
                ref.read(searchControllerProvider.notifier).retry();
              },
              onTopicTap: (topicId) {
                context.push(RoutePaths.readerForTopic(topicId));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBody extends StatelessWidget {
  final SearchState state;
  final VoidCallback onRetry;
  final void Function(int topicId) onTopicTap;

  const _SearchBody({
    required this.state,
    required this.onRetry,
    required this.onTopicTap,
  });

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // Initial
    // =====================================================================

    if (!state.hasQuery) {
      return const SearchInitialState();
    }

    // =====================================================================
    // Loading
    // =====================================================================

    if (state.isSearching) {
      return const Center(child: CircularProgressIndicator());
    }

    // =====================================================================
    // Error
    // =====================================================================

    if (state.error != null) {
      return SearchErrorState(error: state.error!, onRetry: onRetry);
    }

    // =====================================================================
    // Empty
    // =====================================================================

    if (state.isEmpty) {
      return SearchEmptyState(query: state.query);
    }

    // =====================================================================
    // Results
    // =====================================================================

    return ListView.builder(
      padding: const EdgeInsets.only(top: 4, bottom: 24),

      itemCount: state.results.length,

      itemBuilder: (context, index) {
        final topic = state.results[index];

        return SearchResultCard(
          topic: topic,
          onTap: () {
            onTopicTap(topic.id);
          },
        );
      },
    );
  }
}
