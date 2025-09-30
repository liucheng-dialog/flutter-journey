import 'package:flutter/material.dart';
import 'package:my_practice_project/extension.dart';

import '../../common/widget/c_state_widget.dart';
import '../../model/bottom_navigation_bar_model.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  List<BottomNavigationBarModel> get getByNavigationBarItems => [
    BottomNavigationBarModel(Icon(Icons.home), '首页'),
    BottomNavigationBarModel(Icon(Icons.quiz), '设计模式'),
  ];


  @override
  void initState() {
    _controller = AnimationController(vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: _leadingIcon(),
      ),
      drawer: _drawer(),
      body: Container(
        child: Text('首页'),
      ),
      bottomNavigationBar: _bottomNavigationBar(),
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

  // ---------------底部导航---------------
  final  navigationIndex =  ValueNotifier<int>(0);
  Widget _bottomNavigationBar(){
    return navigationIndex.CBuild(builder: (ctx,val,child){
      return BottomNavigationBar(
        currentIndex: val,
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
          navigationIndex.value = index;
        },
      );
    });
  }

  // ----------------抽屉-------------------
  Widget _drawer(){
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text('设计模式'),
          ),
        ],
      ),
    );
  }

  // --------------菜单---------------------
  Widget _leadingIcon(){
    return Builder(
      builder: (ctx) {
        return IconButton(
          onPressed: (){
            final state = Scaffold.maybeOf(ctx);
            if(state == null) return;
            state.isDrawerOpen ? state.closeDrawer() : state.openDrawer();
          },
          icon: Icon(Icons.menu),
        );
      }
    );
  }
}


class DrawerView extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _drawerHeader(),
        ],
      ),
    );
  }

  Widget _drawerHeader(){
    return DrawerHeader(
      child: Column(
       children: [
         CAvatar(),
         CText('用户',),
       ],
      ),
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