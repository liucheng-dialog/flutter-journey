import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:my_practice_project/model/route_mate_info.dart';

import '../../view/design_model_view/design_model_view.dart';
class DesignModelRouter {
  // /design-model
  static const String designModelPath = '/';
  static const String designModelName = '设计模式';


  static List<GoRoute> get designModel => [
    GoRoute(
      path: designModelPath,
      name: designModelName,
      builder: (context, state) => DesignModeView(),
      routes:  designModelChildRoutes.map((e) => GoRoute(
        path: e.path,
        name: e.name,
        builder: (context, state) => e.builder!(context, state),
      )).toList(),
    ),
  ];


  static List<RouteMateInfo> get designModelChildRoutes => [
    RouteMateInfo(
      path: 'singletonPattern',
      name: '单例模式',
      builder: (context, state)  {
         return Container();
      },
    ),
  ];



}
