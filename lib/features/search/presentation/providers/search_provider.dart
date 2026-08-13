import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/search_controller.dart';

final searchControllerProvider =
    NotifierProvider.autoDispose<SearchController, SearchState>(
      SearchController.new,
    );
