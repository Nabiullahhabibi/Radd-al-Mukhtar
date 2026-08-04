import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../core/services/initialization_service.dart';

import '../data/seed/database_seeder.dart';
import '../data/seed/seed_loader.dart';

import 'database_provider.dart';




final initializationServiceProvider =
    Provider<InitializationService>((ref) {


  final database =
      ref.watch(databaseProvider);



  return InitializationService(
    database,
  );

});



final initializationProvider =
    FutureProvider<void>((ref) async {


  final service =
      ref.watch(initializationServiceProvider);



  await service.initialize();


});