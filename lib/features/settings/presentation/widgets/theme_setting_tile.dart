import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/settings_provider.dart';

class ThemeSettingTile extends ConsumerWidget {
  const ThemeSettingTile({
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
        return const ListTile(
          title: Text('Theme'),
          trailing: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
        );
      },

      error: (error, stackTrace) {
        return const ListTile(
          title: Text('Theme'),
          subtitle: Text(
            'Unable to load theme settings',
          ),
        );
      },

      data: (state) {
        return ListTile(
          leading: const Icon(
            Icons.palette_outlined,
          ),

          title: const Text(
            'Theme',
          ),

          subtitle: Text(
            _themeName(state.themeMode),
          ),

          trailing: DropdownButton<ThemeMode>(
            value: state.themeMode,

            underline: const SizedBox(),

            items: const [
              DropdownMenuItem(
                value: ThemeMode.system,
                child: Text('System'),
              ),
              DropdownMenuItem(
                value: ThemeMode.light,
                child: Text('Light'),
              ),
              DropdownMenuItem(
                value: ThemeMode.dark,
                child: Text('Dark'),
              ),
            ],

            onChanged: (mode) {
              if (mode == null) return;

              ref
                  .read(
                    settingsControllerProvider
                        .notifier,
                  )
                  .setThemeMode(mode);
            },
          ),
        );
      },
    );
  }

  String _themeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return 'Follow system theme';

      case ThemeMode.light:
        return 'Light theme';

      case ThemeMode.dark:
        return 'Dark theme';
    }
  }
}