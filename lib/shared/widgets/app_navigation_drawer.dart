import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/route_paths.dart';
import 'app_navigation_section.dart';

class AppNavigationDrawer extends StatelessWidget {
  const AppNavigationDrawer({super.key});

  int? _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    if (_isChaptersRoute(location)) {
      return 0;
    }

    if (_isBookmarksRoute(location)) {
      return 1;
    }

    if (_isSettingsRoute(location)) {
      return 2;
    }

    if (_isAboutRoute(location)) {
      return 3;
    }

    return null;
  }

  bool _isChaptersRoute(String location) {
    return location == RoutePaths.chapters || location.startsWith('/chapters/');
  }

  bool _isBookmarksRoute(String location) {
    return location == RoutePaths.bookmarks;
  }

  bool _isSettingsRoute(String location) {
    return location == RoutePaths.settings;
  }

  bool _isAboutRoute(String location) {
    return location == RoutePaths.about;
  }

  void _navigate(BuildContext context, String path) {
    Navigator.of(context).pop();

    if (GoRouterState.of(context).uri.path == path) {
      return;
    }

    context.go(path);
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _selectedIndex(context);

    return NavigationDrawer(
      selectedIndex: selectedIndex,

      onDestinationSelected: (index) {
        switch (index) {
          case 0:
            _navigate(context, RoutePaths.chapters);
            break;

          case 1:
            _navigate(context, RoutePaths.bookmarks);
            break;

          case 2:
            _navigate(context, RoutePaths.settings);
            break;

          case 3:
            _navigate(context, RoutePaths.about);
            break;
        }
      },

      header: const _DrawerHeader(),

      children: const [
        AppNavigationSection(title: 'MAIN'),

        NavigationDrawerDestination(
          icon: Icon(Icons.menu_book_outlined),
          selectedIcon: Icon(Icons.menu_book),
          label: Text('Chapters'),
        ),

        NavigationDrawerDestination(
          icon: Icon(Icons.bookmark_outline),
          selectedIcon: Icon(Icons.bookmark),
          label: Text('Bookmarks'),
        ),

        Divider(indent: 20, endIndent: 20),

        AppNavigationSection(title: 'OTHER'),

        NavigationDrawerDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: Text('Settings'),
        ),

        NavigationDrawerDestination(
          icon: Icon(Icons.info_outline),
          selectedIcon: Icon(Icons.info),
          label: Text('About'),
        ),
      ],
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.menu_book,
              size: 28,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Text(
              'Radd Al-Mukhtar',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
