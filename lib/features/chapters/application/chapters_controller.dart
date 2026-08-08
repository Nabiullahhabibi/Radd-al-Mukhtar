import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../data/repositories/chapters_repository.dart';

class ChaptersController {
  final ChaptersRepository _repository;

  const ChaptersController(this._repository);

  /// Loads all chapters belonging to the specified book.
  ///
  /// Chapters are returned in their database-defined order.
  Future<List<Chapter>> loadChapters(int bookId) {
    return _repository.getChapters(bookId);
  }
}