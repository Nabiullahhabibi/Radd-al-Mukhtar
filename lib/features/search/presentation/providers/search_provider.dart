import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/search_controller.dart';

final searchControllerProvider =
    NotifierProvider<SearchController, SearchState>(
  SearchController.new,
);