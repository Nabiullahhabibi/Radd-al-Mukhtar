import 'package:flutter/material.dart';

class LibraryLoading extends StatelessWidget {
  const LibraryLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}