import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/repository_provider.dart';
import '../../application/chapters_controller.dart';

final chaptersControllerProvider =
    Provider<ChaptersController>((ref) {
  return ChaptersController(
    ref.watch(chaptersRepositoryProvider),
  );
});

/// Loads chapters for the currently selected book.
///
/// For now Radd Al-Mukhtar contains one book, so we use book ID 1.
///
/// Later, when multiple books are supported, this provider can receive
/// the selected book ID dynamically.
final chaptersProvider =
    FutureProvider.autoDispose<List<Chapter>>((ref) async {
  final controller =
      ref.watch(chaptersControllerProvider);

  return controller.loadChapters(1);
});


/*

because you currently have one book.

However, this is not something I want to keep permanently.

Later we'll have something like:

chaptersProvider(bookId)

or obtain the selected book from the application state. 

*/