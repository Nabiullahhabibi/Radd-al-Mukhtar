import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/splash_provider.dart';
import '../widgets/splash_logo.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() =>
      _SplashPageState();
}

class _SplashPageState
    extends ConsumerState<SplashPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.listenManual(
        splashInitializationProvider,
        (previous, next) {
          next.when(
            data: (_) {
              if (!mounted) return;

              context.go('/library');
            },

            loading: () {},

            error: (error, stackTrace) {
              debugPrint(error.toString());
            },
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final initialization =
        ref.watch(splashInitializationProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: initialization.when(
            loading: () => const Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                SplashLogo(),

                SizedBox(height: 40),

                CircularProgressIndicator(),
              ],
            ),

            data: (_) => const SplashLogo(),

            error: (error, stackTrace) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}