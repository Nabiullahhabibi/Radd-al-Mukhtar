import '../../../core/services/initialization_service.dart';

class SplashController {
  final InitializationService _initializationService;

  const SplashController(this._initializationService);

  Future<void> initialize() {
    return _initializationService.initialize();
  }
}