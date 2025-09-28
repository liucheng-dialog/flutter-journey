import 'package:go_router/go_router.dart';

class RouteMateInfo {
  final String path;
  final String name;
  final GoRouterWidgetBuilder? builder;

  RouteMateInfo({
    required this.path,
    required this.name,
    required this.builder,
  });
}
