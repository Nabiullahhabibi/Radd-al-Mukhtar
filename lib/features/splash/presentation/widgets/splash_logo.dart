import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [

        Icon(
          Icons.menu_book_rounded,
          size: 96,
        ),

        SizedBox(height: 24),

        Text(
          'رد المحتار',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 8),

        Text(
          'Radd Al-Mukhtar',
        ),
      ],
    );
  }
}