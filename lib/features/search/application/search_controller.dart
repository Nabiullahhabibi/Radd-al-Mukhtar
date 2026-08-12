import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:radd_al_mukhtar/providers/repository_provider.dart';

import '../../../data/database/app_database.dart';
import '../../../data/repositories/topics_repository.dart';

class SearchState {
  final String query;
  final List<Topic> results;
  final bool isSearching;
  final Object? error;

  const SearchState({
    this.query = '',
    this.results = const [],
    this.isSearching = false,
    this.error,
  });

  bool get hasQuery => query.trim().isNotEmpty;

  bool get hasResults => results.isNotEmpty;

  bool get isEmpty =>
      hasQuery &&
      !isSearching &&
      error == null &&
      results.isEmpty;

  SearchState copyWith({
    String? query,
    List<Topic>? results,
    bool? isSearching,
    Object? error,
    bool clearError = false,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      isSearching: isSearching ?? this.isSearching,
      error: clearError ? null : error ?? this.error,
    );
  }
}

class SearchController extends Notifier<SearchState> {
  late final TopicsRepository _topicsRepository;

  Timer? _debounce;

  @override
  SearchState build() {
    _topicsRepository = ref.read(topicsRepositoryProvider);

    ref.onDispose(() {
      _debounce?.cancel();
    });

    return const SearchState();
  }

  void search(String value) {
    final query = value.trim();

    _debounce?.cancel();

    if (query.isEmpty) {
      state = const SearchState();
      return;
    }

    state = state.copyWith(
      query: value,
      results: const [],
      isSearching: true,
      clearError: true,
    );

    _debounce = Timer(
      const Duration(milliseconds: 350),
      () {
        _performSearch(query);
      },
    );
  }

  Future<void> _performSearch(String query) async {
    try {
      final results =
          await _topicsRepository.searchTopics(query);

      if (state.query.trim() != query) {
        return;
      }

      state = state.copyWith(
        results: results,
        isSearching: false,
        clearError: true,
      );
    } catch (error) {
      if (state.query.trim() != query) {
        return;
      }

      state = state.copyWith(
        results: const [],
        isSearching: false,
        error: error,
      );
    }
  }

  void clear() {
    _debounce?.cancel();

    state = const SearchState();
  }

  Future<void> retry() async {
    final query = state.query.trim();

    if (query.isEmpty) {
      return;
    }

    state = state.copyWith(
      isSearching: true,
      clearError: true,
    );

    await _performSearch(query);
  }
}