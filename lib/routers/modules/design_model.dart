import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:my_practice_project/model/route_mate_info.dart';

import '../../view/design_model_view/design_model_view.dart';

class DesignModelRouter {
  // /design-model
  static const String designModelPath = '/design-model';
  static const String designModelName = '设计模式';


  static List<RouteMateInfo> typeRoutes = [
    RouteMateInfo(
      path: 'creational',
      name: '创造型',
      list: creationalList
    ),
    RouteMateInfo(
      path: 'structural',
      name: '结构型',
      list: structuralList
    ),
    RouteMateInfo(
      path: 'behavioral',
      name: '行为型',
      list: behavioralList
    ),
  ];


  static List<RouteMateInfo> creationalList = [
    RouteMateInfo(
      path: 'Abstract Factory',
      name: '抽象工厂模式',
      description: '提供一个接口，用于创建相关或依赖的对象族，而无需指定它们的具体类。'
    ),
    RouteMateInfo(
      path: 'Builder',
      name: '生成器模式',
      description: '将对象的构造过程分解为多个步骤，使相同的构造过程可以创建不同的表示。'
    ),
    RouteMateInfo(
      path: 'Factory Method',
      name: '工厂方法模式',
      description:'定义用于创建对象的接口，但让子类决定实例化哪个类。工厂方法允许类将实例化延迟到子类。'
    ),
    RouteMateInfo(
      path: 'Prototype',
      name: '原型模式',
      description: '使用原型实例指定要创建的对象类型，并通过复制该实例来创建新对象。'
    ),
    RouteMateInfo(
      path: 'Singleton',
      name: '单例模式',
      description: '确保一个类只有一个实例，并提供一个全局访问点。'
    ),
  ];
  static List<RouteMateInfo> structuralList = [];
  static List<RouteMateInfo> behavioralList = [];


  static List<GoRoute> get designModel => [
    GoRoute(
      path: designModelPath,
      name: designModelName,
      builder: (context, state) => DesignModeView(),
      routes:[
        GoRoute(
          path: typeRoutes[0].path,
          name: typeRoutes[0].name,
          builder: (context, state) => DesignModeView(),
        )
      ]
      // designModelChildRoutes.map((e) => GoRoute(
      //   path: e.path,
      //   name: e.name,
      //   builder: (context, state) => e.builder!(context, state),
      // )).toList(),
    ),
  ];

}
