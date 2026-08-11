import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/settings_provider.dart';
import '../widgets/font_size_setting.dart';
import '../widgets/theme_setting_tile.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final settings =
        ref.watch(settingsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
        ),
      ),

      body: settings.when(
        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },

        error: (error, stackTrace) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Unable to load settings.\n\n$error',
                textAlign: TextAlign.center,
              ),
            ),
          );
        },

        data: (_) {
          return ListView(
            children: [
              // ===============================================================
              // Appearance
              // ===============================================================

              const _SettingsSectionTitle(
                title: 'Appearance',
              ),

              const ThemeSettingTile(),

              const Divider(
                height: 1,
              ),

              // ===============================================================
              // Reader
              // ===============================================================

              const _SettingsSectionTitle(
                title: 'Reader',
              ),

              const FontSizeSetting(),
            ],
          );
        },
      ),
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  final String title;

  const _SettingsSectionTitle({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        24,
        16,
        8,
      ),

      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}