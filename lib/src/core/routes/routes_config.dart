import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';

class AppRoutes {
  AppRoutes._();
  static GoRouter configs = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: RoutesPath.splashPage,
        builder: (BuildContext context, GoRouterState state) {
          return const Scaffold(body: Center(child: Text('Splash Page')));
        },
      ),
    ],
  );
}
