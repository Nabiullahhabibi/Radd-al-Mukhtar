import 'package:flutter/material.dart';

class PashtoContent extends StatelessWidget {
  final String content;

  const PashtoContent({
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
          fontFamily: 'NotoSansArabic',
          fontSize: 18,
          height: 2.0,
        ),
      ),
    );
  }
}