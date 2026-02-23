import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/init/states/init_view_model.dart';
import '../../presentation/init/views/init_screen.dart';
import '../enums/enums.dart';

class AppRouter {
  GoRouter get router => _router;

  final GoRouter _router = GoRouter(
    routes: [
      // INIT SCREEN
      GoRoute(
        path: Routes.init.path,
        name: Routes.init.path,
        builder: (context, state) => BlocProvider<InitViewModel>(
          create: (_) => InitViewModel(),
          child: InitScreen(),
        ),
      ),

      // AUTH SCREEN
      GoRoute(
        path: Routes.authentication.path,
        name: Routes.authentication.path,
        builder: (context, state) {},
      ),

      // HOME SCREEN
      GoRoute(
        path: Routes.home.path,
        name: Routes.home.path,
        builder: (context, state) {},
      ),
    ],
  );

  static Page<dynamic> _createDialog({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
    required bool dissmissible,
  }) {
    return CustomTransitionPage<void>(
      transitionDuration: 300.ms,
      opaque: false,
      barrierDismissible: dissmissible,
      barrierColor: Colors.black12.withAlpha(100),
      maintainState: true,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: child,
    );
  }

  static Page<dynamic> _createModal({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
    required bool dissmissible,
  }) {
    return CustomTransitionPage<void>(
      transitionDuration: 300.ms,
      opaque: false,
      barrierDismissible: dissmissible,
      barrierColor: Colors.black12.withAlpha(100),
      maintainState: true,
      transitionsBuilder: (_, animation, __, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeOutCubic; // Courbe d'animation
        final tween = Tween(begin: begin, end: end);
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: curve,
        );
        return SlideTransition(
          position: tween.animate(curvedAnimation),
          child: FadeTransition(opacity: curvedAnimation, child: child),
        );
      },
      child: child,
    );
  }
}
