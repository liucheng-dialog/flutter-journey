import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../di/service_locator.dart';
import '../shejimoshi/celue/i_shippng_page.dart';
import '../shejimoshi/danli/singleton_pattern_page.dart';
import '../shejimoshi/fuhemoshi/file_page.dart';
import '../tools/screen_helper.dart';

class GoRouterHelper {


  static final GoRouter _routes = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: '设计模式',
        builder: (BuildContext context, GoRouterState state) {
          ServiceLocator.contextSetup(context);
          return HomePage();
        },
        routes: <RouteBase>[
          GoRoute(
            path: '/singletonPattern',
            name: '单例模式',
            builder: (BuildContext context, GoRouterState state) {
              return SingletonPatternPage();
            },
          ),
          GoRoute(
            path: '/template',
            name: '模版模式',
            builder: (BuildContext context, GoRouterState state) {
              return SingletonPatternPage();
            },
          ),
          GoRoute(
            path: '/complexMethod',
            name: '复合方法',
            builder: (BuildContext context, GoRouterState state) {
              return FilePage();
            },
          ),
          GoRoute(
            path: '/strategyPattern',
            name: '策略模式',
            builder: (BuildContext context, GoRouterState state) {
              return StrategyExample();
            },
          ),

        ],
      ),

    ],
  );

  static get routes => _routes;

  static List<RouteBase> getChildRoutesByName(String parentRouteName) {
    for (final route in routes.configuration.routes) {
      // 只处理 GoRoute 类型（排除 ShellRoute 等）
      if (route is GoRoute && route.name == parentRouteName) {
        return route.routes; // 返回找到的父路由的子路由列表
      }
    }
    // 如果需要递归查找嵌套更深的子路由，可以在这里添加递归逻辑
    return [];
  }
}







class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final designModelChildRoutes = GoRouterHelper.getChildRoutesByName('设计模式');

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: ScreenHelper.screenSafety.top),
      child: Card(
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              delegate: MySliverPersistentHeaderDelegate('设计模式'),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      final childRoute = designModelChildRoutes[index] as GoRoute?;
                      return ListTile(
                        title: Text(childRoute?.name ?? 'Item #$index'),
                        onTap: () {
                          final path = childRoute?.path ?? '';
                          print(path);
                          context.push(path);
                        },
                      );
                    },
                childCount: designModelChildRoutes.length,
              ),
            )
          ],
        ),
      ),
    );
  }
}


class  MySliverPersistentHeaderDelegateV2 extends SliverPersistentHeaderDelegate {
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.blue,
      child: Text('设计模式'),
    );
  }

  @override
  double get minExtent => 100.0;

  @override
  double get maxExtent => 200.0;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
     return false;
  }
}

class MySliverPersistentHeaderDelegate extends SliverPersistentHeaderDelegate {
  MySliverPersistentHeaderDelegate(this.title);

  final String title;
  @override
  double get minExtent => 30.0;

  @override
  double get maxExtent => 30.0;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    print(shrinkOffset);
    print(overlapsContent);
    return Container(
      color: Theme.of(context).canvasColor,
      /// 如果这边是声明位置 则直接布局失败
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
