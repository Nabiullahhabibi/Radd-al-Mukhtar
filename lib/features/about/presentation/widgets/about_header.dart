import 'package:flutter/material.dart';

class AboutHeader extends StatelessWidget {
  const AboutHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // =====================================================================
        // App Icon
        // =====================================================================

        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(
            Icons.menu_book,
            size: 52,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),

        const SizedBox(height: 20),

        // =====================================================================
        // App Name
        // =====================================================================

        Text(
          'Radd Al-Mukhtar',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        // =====================================================================
        // Arabic Name
        // =====================================================================

        const Text(
          'رد المحتار',
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Amiri',
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          'Digital Reader',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}