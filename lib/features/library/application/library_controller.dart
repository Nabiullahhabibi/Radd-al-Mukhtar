import '../../../data/database/app_database.dart';
import '../../../data/repositories/library_repository.dart';

class LibraryController {
  final LibraryRepository _repository;

  const LibraryController(this._repository);

  Future<List<Book>> getBooks() {
    return _repository.getBooks();
  }
}