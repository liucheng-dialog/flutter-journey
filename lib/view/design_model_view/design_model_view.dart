import 'package:flutter/material.dart';
import 'package:my_practice_project/common/widget/c_state_widget.dart';
import '../../constants/app_theme_helper.dart';
import '../../model/route_mate_info.dart';
import '../../routers/app_router.dart';
import '../../routers/modules/design_model.dart';

/// 设计模式
class DesignModeView extends StatefulWidget {
  const DesignModeView({Key? key}) : super(key: key);

  @override
  _DesignModeViewState createState() => _DesignModeViewState();
}

class _DesignModeViewState extends State<DesignModeView> with SingleTickerProviderStateMixin {

  // final designModelChildRoutes = AppRouterHelper.getChildRoutesByName();
  List<RouteMateInfo> get tabTitles => DesignModelRouter.typeRoutes ;
  TabController? _tabController;




  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: tabTitles.length);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              floating: true,
              elevation: 0,
              toolbarHeight: 80,
              title: IconButton(
                  onPressed: (){
                    AppThemeHelper().setIsDark(!AppThemeHelper().isDark.value);
                    // WidgetsFlutterBinding.ensureInitialized().performReassemble();
                  },
                  color: Theme.of(context).primaryColor,
                  icon: Icon( AppThemeHelper().isDark.value ? Icons.brightness_5 : Icons.brightness_3,)
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Center(
                  child: CAvatar(),
                ),
              ),
              expandedHeight: 80,
              bottom: TabBar(
                controller: _tabController,
                tabs: tabTitles.map((e) => CText(e.name,)).toList(),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children:
            tabTitles.map((e){
              return pageWidget(e);
            }).toList(),


        ),

      ),
    );

    //   Scaffold(
    //   body: CustomScrollView(
    //     slivers: [
    //       SliverAppBar(
    //         pinned: true,
    //         floating: true,
    //         title: CText(
    //           text: '设计模式',
    //         ),
    //         // leading: CAvatar(),
    //         expandedHeight: 120.0,
    //         flexibleSpace: FlexibleSpaceBar(
    //              background: Center(
    //                child: CAvatar(),
    //              ),
    //         ),
    //         bottom: TabBar(
    //           controller: _tabController,
    //           tabs: tabTitles.map((e) => CText(text: e,)).toList(),
    //         ),
    //       ),
    //       SliverToBoxAdapter(
    //         child: PageView.builder(
    //           itemCount: tabTitles.length,
    //           itemBuilder: (BuildContext context, int index) {
    //             return CText(text: tabTitles[index],);
    //           }
    //         ),
    //       ),
    //       // SliverFillViewport(
    //       //     delegate: SliverChildBuilderDelegate(
    //       //       (BuildContext context, int index) {
    //       //         return  PageView.builder(
    //       //             itemCount: tabTitles.length,
    //       //             itemBuilder: (BuildContext context, int index) {
    //       //               return CText(text: tabTitles[index],);
    //       //             }
    //       //         );
    //       //         //   TabBarView(
    //       //         //   controller: _tabController,
    //       //         //   children: [
    //       //         //     CText(text: '创造型模式',),
    //       //         //     CText(text: '结构型模式',),
    //       //         //     CText(text: '行为型模式',),
    //       //         //   ],
    //       //         // );
    //       //       },
    //       //       // childCount: tabTitles.length,
    //       //     ),
    //       // )
    //       /// -----循环列表-----
    //       // SliverFixedExtentList(
    //       //   itemExtent: 50.0,
    //       //   delegate: SliverChildBuilderDelegate(
    //       //         (BuildContext context, int index) {
    //       //       return ListTile(
    //       //         title: CText(text: '单例模式${index+1}',),
    //       //       );
    //       //
    //       //     },
    //       //     childCount: 50,
    //       //   ),
    //       // ),
    //     ],
    //     // body: PageView.builder(
    //     //     itemCount: designModelChildRoutes.length,
    //     //     itemBuilder: (BuildContext ctx, int index){
    //     //       return _itemWidget();
    //     //     }
    //     // ),
    //   ),
    // );
  }

  Widget pageWidget(RouteMateInfo e){
    return Container(
      child: ListView.builder(
        itemCount: e.list.length,
        shrinkWrap: true,
        padding: EdgeInsets.zero, /// 会留白 有默认值
        // itemExtent: 50.0,
        itemBuilder: (BuildContext context, int index) {
          final des = e.list[index].description;
          return ExpansionTile(
            title: ListTile(
              title: CText(e.list[index].name,),
            ),
            children: [
              if(des != null) ListTile(
                title: CText(e.list[index].description ?? '',),
              ),
            ] ,
          );
        },
      ),
    );
  }
}
