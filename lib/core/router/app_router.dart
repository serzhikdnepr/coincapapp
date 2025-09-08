import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/assets_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: true,
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const AssetsListScreen();
      },
    ),
  ],
);

GoRouter get appRouter => router;
