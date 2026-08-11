// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../core/router/app_router.dart';
// import '../core/theme/app_theme.dart';
// import '../core/theme/theme_constants.dart';
// import '../core/theme/theme_mode_provider.dart';

// class RaddAlMukhtarApp extends ConsumerWidget {
//   const RaddAlMukhtarApp({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeMode = ref.watch(themeModeProvider);

//     return MaterialApp.router(
//       debugShowCheckedModeBanner: false,

//       title: ThemeConstants.appName,

//       theme: AppTheme.light,

//       darkTheme: AppTheme.dark,

//       themeMode: themeMode,

//       routerConfig: AppRouter.router,
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_constants.dart';
import '../features/settings/presentation/providers/settings_provider.dart';

class RaddAlMukhtarApp extends ConsumerWidget {
  const RaddAlMukhtarApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final settings =
        ref.watch(settingsControllerProvider);

    return settings.when(
      loading: () {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: ThemeConstants.appName,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          home: const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        );
      },

      error: (error, stackTrace) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: ThemeConstants.appName,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          home: Scaffold(
            body: Center(
              child: Text(
                'Unable to load settings.\n\n$error',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      },

      data: (state) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,

          title: ThemeConstants.appName,

          theme: AppTheme.light,

          darkTheme: AppTheme.dark,

          themeMode: state.themeMode,

          routerConfig: AppRouter.router,
        );
      },
    );
  }
}