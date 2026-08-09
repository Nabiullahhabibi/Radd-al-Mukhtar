import '../database/app_database.dart';
import '../database/daos/topic_dao.dart';

class TopicsRepository {
  final TopicDao _topicDao;

  const TopicsRepository(this._topicDao);

  // ----------------------------------------------------------
  // Topics
  // ----------------------------------------------------------

  Future<List<Topic>> getTopics(int chapterId) {
    return _topicDao.getTopics(chapterId);
  }

  Future<Topic?> getTopic(int id) {
    return _topicDao.getTopic(id);
  }

  Stream<List<Topic>> watchTopics(int chapterId) {
    return _topicDao.watchTopics(chapterId);
  }

  Stream<Topic?> watchTopic(int id) {
    return _topicDao.watchTopic(id);
  }
}