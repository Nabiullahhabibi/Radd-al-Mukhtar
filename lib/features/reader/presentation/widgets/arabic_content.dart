import 'package:flutter/material.dart';

class ArabicContent extends StatelessWidget {
  final String content;

  const ArabicContent({
    super.key,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Text(
        content,
        textAlign: TextAlign.justify,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontFamily: 'Amiri',
          fontSize: 22,
          height: 2.0,
        ),
      ),
    );
  }
}