import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:radd_al_mukhtar/features/bookmarks/presentation/pages/bookmarks_page.dart';
import 'package:radd_al_mukhtar/features/chapters/presentation/pages/chapters_page.dart';
import 'package:radd_al_mukhtar/features/reader/presentation/pages/reader_page.dart';
import 'package:radd_al_mukhtar/features/search/presentation/pages/search_page.dart';
import 'package:radd_al_mukhtar/features/settings/presentation/pages/settings_page.dart';
import 'package:radd_al_mukhtar/features/splash/presentation/pages/splash_page.dart';
import 'package:radd_al_mukhtar/features/topics/presentation/pages/topics_page.dart';

// import '../../features/about/presentation/pages/about_page.dart';
// import '../../features/bookmarks/presentation/pages/bookmarks_page.dart';
// import '../../features/library/presentation/pages/library_page.dart';
// import '../../features/reader/presentation/pages/reader_page.dart';
// import '../../features/search/presentation/pages/search_page.dart';
// import '../../features/settings/presentation/pages/settings_page.dart';
// import '../../features/splash/presentation/pages/splash_page.dart';
// import '../../features/topics/presentation/pages/topics_page.dart';
// import '../../features/chapters/presentation/pages/chapters_page.dart';

import 'route_names.dart';
import 'route_paths.dart';

abstract final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,

    initialLocation: RoutePaths.splash,

    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashPage(),
      ),

     
      GoRoute(
        path: RoutePaths.chapters,
        name: RouteNames.chapters,
        builder: (context, state) => const ChaptersPage(),
      ),

      GoRoute(
        path: RoutePaths.topics,
        name: RouteNames.topics,
        builder: (context, state) {
          final chapterId = int.parse(state.pathParameters['chapterId']!);

          return TopicsPage(chapterId: chapterId);
        },
      ),


       GoRoute(
        path: RoutePaths.reader,
        name: RouteNames.reader,
        builder: (context, state) {
          final topicId = int.parse(
            state.pathParameters['topicId']!,
          );

          return ReaderPage(
            topicId: topicId,
          );
        },
      ),

GoRoute(
  path: RoutePaths.bookmarks,
  name: RouteNames.bookmarks,
  builder: (context, state) =>
      const BookmarksPage(),
),


   // -----------------------------------------------------------------------
      // Bookmarks
      // -----------------------------------------------------------------------


GoRoute(
  path: RoutePaths.search,
  name: RouteNames.search,
  builder: (context, state) => const SearchPage(),
),
      // GoRoute(
      //   path: RoutePaths.search,
      //   name: RouteNames.search,
      //   builder: (context, state) {
      //     return const Scaffold(
      //       body: Center(
      //         child: Text('Search'),
      //       ),
      //     );
      //   },
      // ),

   

      // -----------------------------------------------------------------------
      // Settings
      // -----------------------------------------------------------------------

      // GoRoute(
      //   path: RoutePaths.settings,
      //   name: RouteNames.settings,
      //   builder: (context, state) {
      //     return const Scaffold(
      //       body: Center(
      //         child: Text('Settings'),
      //       ),
      //     );
      //   },
      // ),

      GoRoute(
  path: RoutePaths.settings,
  name: RouteNames.settings,
  builder: (context, state) => const SettingsPage(),
),

      // -----------------------------------------------------------------------
      // About
      // -----------------------------------------------------------------------

      GoRoute(
        path: RoutePaths.about,
        name: RouteNames.about,
        builder: (context, state) {
          return const Scaffold(
            body: Center(
              child: Text('About'),
            ),
          );
        },
      ),
    ],


    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Text(
            'Page Not Found\n${state.uri}',
            textAlign: TextAlign.center,
          ),
        ),
      );
    },
  );
}
