import 'package:flutter/material.dart';

class SearchInitialState extends StatelessWidget {
  const SearchInitialState({
    super.key,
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
              Icons.manage_search,
              size: 72,
              color: theme.colorScheme.primary,
            ),

            const SizedBox(height: 20),

            Text(
              'Search the book',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Search topic numbers, Arabic titles, '
              'Pashto titles, and their content.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}