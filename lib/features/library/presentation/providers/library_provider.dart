import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/repository_provider.dart';
import '../../application/library_controller.dart';

final libraryControllerProvider =
    Provider<LibraryController>((ref) {
  return LibraryController(
    ref.watch(libraryRepositoryProvider),
  );
});

final booksProvider =
    FutureProvider<List<Book>>((ref) async {
  final controller =
      ref.watch(libraryControllerProvider);

  return controller.getBooks();
});