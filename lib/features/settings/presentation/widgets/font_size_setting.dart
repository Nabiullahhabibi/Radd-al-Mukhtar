import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/settings_provider.dart';

class FontSizeSetting extends ConsumerWidget {
  const FontSizeSetting({
    super.key,
  });

  static const double _minSize = 14.0;
  static const double _maxSize = 30.0;
  static const double _step = 1.0;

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
          title: Text('Reader text size'),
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
          title: Text('Reader text size'),
          subtitle: Text(
            'Unable to load text size',
          ),
        );
      },

      data: (state) {
        final fontSize = state.readerFontSize;

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  const Icon(
                    Icons.text_fields,
                  ),

                  const SizedBox(width: 16),

                  const Expanded(
                    child: Text(
                      'Reader text size',
                    ),
                  ),

                  Text(
                    '${fontSize.toInt()}',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium,
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Slider(
                min: _minSize,
                max: _maxSize,
                divisions:
                    ((_maxSize - _minSize) / _step)
                        .round(),
                value: fontSize,

                label: fontSize
                    .toInt()
                    .toString(),

                onChanged: (value) {
                  ref
                      .read(
                        settingsControllerProvider
                            .notifier,
                      )
                      .setReaderFontSize(value);
                },
              ),

              Text(
                'This size is used for both Arabic and Pashto text.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall,
              ),
            ],
          ),
        );
      },
    );
  }
}