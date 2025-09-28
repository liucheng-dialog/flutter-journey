import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../di/service_locator.dart';
import '../model/bottom_navigation_bar_model.dart';
import '../shejimoshi/celue/i_shippng_page.dart';
import '../shejimoshi/danli/singleton_pattern_page.dart';
import '../shejimoshi/fuhemoshi/file_page.dart';
import 'modules/design_model.dart';

class AppRouterHelper {

  static GoRouter get routes => _router;

  static final GoRouter _router = GoRouter(
    // initialLocation: DesignModelRouter.designModelPath,
    routes: <RouteBase>[
      ...DesignModelRouter.designModel
    ]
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






/// ---Home----
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // final designModelChildRoutes = GoRouterHelper.getChildRoutesByName('设计模式');

  final navigationIndex = 0;

  List<BottomNavigationBarModel> get getByNavigationBarItems => [
    BottomNavigationBarModel(Icon(Icons.home), '首页'),
    BottomNavigationBarModel(Icon(Icons.hdr_strong), '设计模式'),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // DrawerHeader(
            //   decoration: BoxDecoration(
            //     color: Colors.blue,
            //   ),
            //   child: Text('设计模式'),
            // ),
          ],
        ),
      ),
      body: Container(
        child: Text('首页'),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: getByNavigationBarItems.map((e) =>
            BottomNavigationBarItem(
              icon: e.icon,
              label: e.label,
            )).toList(),
        selectedIconTheme: IconThemeData(
          color: Colors.red,
        ),
        unselectedIconTheme: IconThemeData(
          color: Colors.white60,
        ),
        onTap: (int index) {

        },
      ),
      // body: Padding(
      //   padding: EdgeInsets.only(top: ScreenHelper.screenSafety.top),
      //   child: Card(
      //     child: CustomScrollView(
      //       slivers: [
      //         SliverPersistentHeader(
      //           delegate: MySliverPersistentHeaderDelegate('设计模式'),
      //           pinned: true,
      //         ),
      //         SliverList(
      //           delegate: SliverChildBuilderDelegate(
      //                 (BuildContext context, int index) {
      //               final childRoute = designModelChildRoutes[index] as GoRoute?;
      //               return ListTile(
      //                 title: Text(childRoute?.name ?? 'Item #$index'),
      //                 onTap: () {
      //                   final path = childRoute?.path ?? '';
      //                   print(path);
      //                   context.push(path);
      //                 },
      //               );
      //             },
      //             childCount: designModelChildRoutes.length,
      //           ),
      //         )
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}

/// ---固定悬浮----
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

/// ---InheritedWidget----
/// 用于在子树中共享数据

class CHomeInheritedWidget extends InheritedWidget{
  CHomeInheritedWidget({required super.child});


  int _navigationIndex = 0;

  int get getNavigationIndex => _navigationIndex;
  set setNavigationIndex(int index) {
    _navigationIndex = index;
  }

  static CHomeInheritedWidget? of(BuildContext context){
    return context.dependOnInheritedWidgetOfExactType<CHomeInheritedWidget>();
  }


  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return _navigationIndex != (oldWidget as CHomeInheritedWidget)._navigationIndex;
  }

}


