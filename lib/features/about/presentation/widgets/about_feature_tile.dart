import 'package:flutter/material.dart';

class AboutFeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const AboutFeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 4,
      ),

      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .secondaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: Theme.of(context)
              .colorScheme
              .onSecondaryContainer,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),

      subtitle: Padding(
        padding: const EdgeInsets.only(
          top: 4,
        ),
        child: Text(
          description,
        ),
      ),
    );
  }
}