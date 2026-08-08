import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_paths.dart';

import '../providers/splash_provider.dart';
import '../widgets/splash_logo.dart';


class SplashPage extends ConsumerWidget {
  const SplashPage({
    super.key,
  });


  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {

    final initialization =
        ref.watch(
          splashInitializationProvider,
        );


    ref.listen<AsyncValue<void>>(
      splashInitializationProvider,
      (previous, next) {

        next.when(

          loading: () {},


          data: (_) {

            if (!context.mounted) {
              return;
            }


            context.go(
              RoutePaths.chapters,
            );

          },


          error: (error, stackTrace) {

            debugPrint(
              'Initialization failed: $error',
            );

            debugPrintStack(
              stackTrace: stackTrace,
            );

          },

        );

      },
    );


    return Scaffold(

      body: SafeArea(

        child: Center(

          child: initialization.when(

            loading: () => const Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                SplashLogo(),

                SizedBox(
                  height: 40,
                ),

                CircularProgressIndicator(),

              ],

            ),


            data: (_) => const SplashLogo(),


            error: (error, stackTrace) {

              return Padding(

                padding:
                    const EdgeInsets.all(24),

                child: Column(

                  mainAxisSize:
                      MainAxisSize.min,

                  children: [

                    const Icon(
                      Icons.error_outline,
                      size: 48,
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    const Text(
                      'Failed to initialize application.',
                      textAlign:
                          TextAlign.center,
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Text(
                      error.toString(),
                      textAlign:
                          TextAlign.center,
                    ),

                  ],

                ),

              );

            },

          ),

        ),

      ),

    );

  }

}