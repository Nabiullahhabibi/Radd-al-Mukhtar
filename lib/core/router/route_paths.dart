/// URL paths used by GoRouter.
///
/// Never hardcode paths anywhere else.
abstract final class RoutePaths {
  RoutePaths._();

  static const splash = '/';
  static const library = '/library';
  static const chapters = '/chapters';

  static const topics = '/chapters/:chapterId/topics';

  // static const reader = '/reader';
    static const reader =
      '/reader/:topicId';

  static String readerForTopic(int topicId) {
    return '/reader/$topicId';
  }

  static const search = '/search';
  static const bookmarks = '/bookmarks';
  static const settings = '/settings';
  static const about = '/about';

  static String topicsForChapter(int chapterId) {
    return '/chapters/$chapterId/topics';
  }
}