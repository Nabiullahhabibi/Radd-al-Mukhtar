// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../../core/services/initialization_service.dart';
// import '../../../../providers/initialization_provider.dart';
// import '../../application/splash_controller.dart';

// final splashControllerProvider = Provider<SplashController>((ref) {
//   final service = ref.watch(initializationServiceProvider);

//   return SplashController(service);
// });

// final splashInitializationProvider = FutureProvider<void>((ref) async {
//   final controller = ref.watch(splashControllerProvider);

//   await controller.initialize();
// });


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../providers/initialization_provider.dart';

final splashInitializationProvider =
    initializationProvider;