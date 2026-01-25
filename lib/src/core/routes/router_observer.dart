import 'package:driver_app/src/core/routes/route_cash.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:flutter/material.dart';

class RouteObserverCache extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    _save(route);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    _save(newRoute);
  }

  void _save(Route? route) async {
    final location = route?.settings.name;
    if (location != null && !_isAuthRoute(location)) {
      await RouteCache.saveLastRoute(location);
    }
  }

  bool _isAuthRoute(String route) {
    return route == RoutesPath.loginPage ||
        route == RoutesPath.signUpPage ||
        route == RoutesPath.loginOtpPage ||
        route == RoutesPath.signupOtpPage;
  }
}
