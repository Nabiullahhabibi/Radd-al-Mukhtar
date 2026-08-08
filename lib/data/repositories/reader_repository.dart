import '../database/app_database.dart';
import '../database/daos/topic_dao.dart';

class ReaderRepository {
  final TopicDao _topicDao;

  const ReaderRepository(this._topicDao);

  // ----------------------------------------------------------
  // Reader
  // ----------------------------------------------------------

  Future<Topic?> loadTopic(int topicId) {
    return _topicDao.getTopic(topicId);
  }

  Future<List<Topic>> loadTopics(int chapterId) {
    return _topicDao.getTopics(chapterId);
  }
}


/*  
Later we'll extend it with:

loadReferences()

nextTopic()

previousTopic()

saveReadingPosition()

restoreReadingPosition()


*/