import 'package:go_router/go_router.dart';

class RouteMateInfo {
  final String path;
  final String name;
  final GoRouterWidgetBuilder? builder;
  List<RouteMateInfo> list = [];
  String? description;
  RouteMateInfo({
    required this.path,
    required this.name,
    this.builder,
    this.list = const [],
    this.description,
  });
}
