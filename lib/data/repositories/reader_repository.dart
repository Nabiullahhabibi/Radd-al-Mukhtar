import '../database/daos/reader_dao.dart';

class ReaderRepository {
  final ReaderDao _dao;

  const ReaderRepository(this._dao);

  Future<Topic?> getTopic(int id) {
    return _dao.getTopic(id);
  }

  Future<List<Reference>> getReferences(int topicId) {
    return _dao.getReferences(topicId);
  }

  Future<Topic?> getNextTopic(int id) {
    return _dao.getNextTopic(id);
  }

  Future<Topic?> getPreviousTopic(int id) {
    return _dao.getPreviousTopic(id);
  }
}