import 'package:go_router/go_router.dart';
import '../view/home_view/home_view.dart';
import 'modules/design_model.dart';

class AppRouterHelper {
  static const String _initialPath = '/';
  static const String _initialPageName = 'initialPage';
  static GoRouter get routes => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: _initialPath,
    routes: <RouteBase>[
      initialPage,
      ...DesignModelRouter.designModel,
    ]
  );

  static GoRoute get initialPage => GoRoute(
      path: _initialPath,
      name: _initialPageName,
      builder:(ctx,state) =>
          HomeView()
  );

  static List<RouteBase> getChildRoutesByName({
    String parentRouteName = DesignModelRouter.designModelName,
  }) {
    for (final route in routes.configuration.routes) {
      if (route is GoRoute && route.name == parentRouteName) {
        return route.routes;
      }
    }
    return [];
  }
}



