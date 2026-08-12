import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/search_provider.dart';

class SearchField extends ConsumerStatefulWidget {
  const SearchField({
    super.key,
  });

  @override
  ConsumerState<SearchField> createState() =>
      _SearchFieldState();
}

class _SearchFieldState
    extends ConsumerState<SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  void _onChanged(String value) {
    ref
        .read(searchControllerProvider.notifier)
        .search(value);
  }

  void _clear() {
    _controller.clear();

    ref
        .read(searchControllerProvider.notifier)
        .clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onChanged: _onChanged,

      decoration: InputDecoration(
        hintText: 'Search topics...',

        prefixIcon: const Icon(
          Icons.search,
        ),

        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                tooltip: 'Clear',
                icon: const Icon(
                  Icons.clear,
                ),
                onPressed: _clear,
              )
            : null,

        filled: true,

        fillColor:
            theme.colorScheme.surfaceContainerHighest,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}