import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:my_practice_project/common/di/model/local_data_store/index.dart';
import '../helper/screen_helper.dart';

//--------------------------使用方法---------------------------------------------
// https://www.burkharts.net/apps/blog/one-to-find-them-all-how-to-use-service-locators-with-flutter/
// 单例模式
// sl.registerSingleton<AppModel>(AppModel());
// 懒加载单例模式
// sl.registerLazySingleton<AppModel>(() => AppModelImplementation())
// 工厂模式
// sl.registerFactory<AppModel>( () => AppModelImplementation()) )
// 变体
// void registerFactoryParam<AppModel,String,int>((title, size) => AppModelImplementation(title,size));
// final instance = getIt<AppModel>(param1: 'abc',param2:3); instance 就直接new了

// 更方便切换
// if (emulation){
//   sl.registerSingleton<WeatherAPI>(WeatherAPIEmulation() );
// }else{
//   sl.registerSingleton<WeatherAPI>(new WeatherAPIOpenWeatherMap() );
// }

//注册多个实现  先开启 getIt.enableRegisteringMultipleInstancesOfOneType();
// getIt.registerLazySingleton<MyBase>(
//   () => ImplA(),
// );
// getIt.registerLazySingleton<MyBase>(
//   () => ImplB(),
// );
// 获取 final Iterable<MyBase> instances = getIt.getAll<MyBase>();
// final Iterable<MyBase> instances = await getIt.getAllAsync<MyBase>();


final getIt = GetIt.instance;

/// Dependency Injection(di缩写,依赖注入)
/// Service Locator (服务定位符)

/// V1
/// 声明数组 List<DependencyInjectionBase> get _dependencyInjectionBase
/// 循环初始化 可以分组 可以排序初始化

/// V2
/// 分模块 不整合


class ServiceLocator {

  static Future<void> setup() async{
   await DiLocalDataStore.setup();
  }

  static void contextSetup(BuildContext context) {
     ScreenHelper.setup(context);
  }

}
