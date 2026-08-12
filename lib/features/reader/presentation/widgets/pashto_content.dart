import 'package:flutter/material.dart';

class PashtoContent extends StatelessWidget {
  final String content;
  final double fontSize;

  const PashtoContent({
    super.key,
    required this.content,
    required this.fontSize,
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
          fontSize: fontSize,
          height: 2.0,
        ),
      ),
    );
  }
}