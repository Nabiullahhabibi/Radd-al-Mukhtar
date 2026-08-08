import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/initialization_service.dart';
import 'database_provider.dart';

final initializationServiceProvider =
    Provider<InitializationService>((ref) {
  return InitializationService(
    ref.watch(databaseProvider),
  );
});

final initializationProvider =
    FutureProvider<void>((ref) async {
  final service =
      ref.watch(initializationServiceProvider);

  await service.initialize();
});