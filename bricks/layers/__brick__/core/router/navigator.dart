import '../enums/enums.dart';
import '../service_locator/service_locator.dart';
import 'router.dart';
import 'package:flutter/widgets.dart';

class AppNavigator {
  late AppRouter _router;

  RouteInformationParser<Object> get routeInformationParser =>
      _router.router.routeInformationParser;

  RouteInformationProvider get routeInformationProvider =>
      _router.router.routeInformationProvider;

  RouterDelegate<Object> get routerDelegate => _router.router.routerDelegate;

  Future<AppNavigator> init(AppRouter router) async {
    _router = router;
    ServiceLocator().registerService<AppNavigator>(this);
    return this;
  }

  void pop<T extends Object?>([T? result]) => _router.router.pop<T>(result);

  void _goNamed<T extends Object?>(
    String name, {
    Map<String, String>? pathParameters,
    Object? extra,
  }) async {
    return _router.router.goNamed(
      name,
      pathParameters: pathParameters ?? {},
      extra: extra,
    );
  }

  Future<T?> pushNamed<T extends Object?>(
    String name, {
    Map<String, String>? pathParameters,
    Object? extra,
  }) async {
    return _router.router.pushNamed<T?>(
      name,
      pathParameters: pathParameters ?? {},
      extra: extra,
    );
  }

  // INIT
  void goToInit() => _goNamed(Routes.init.path);

  Future<T?> pushInit<T extends Object?>({Object? extra}) async {
    return pushNamed<T?>(Routes.init.path, extra: extra);
  }

  // AUTH
  void goToAuth() => _goNamed(Routes.authentication.path);

  Future<T?> pushAuth<T extends Object?>({Object? extra}) async {
    return pushNamed<T?>(Routes.authentication.path, extra: extra);
  }

  // HOME
  void goToHome() => _goNamed(Routes.home.path);

  Future<T?> pushHome<T extends Object?>({Object? extra}) async {
    return pushNamed<T?>(Routes.home.path, extra: extra);
  }
}
