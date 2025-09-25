
/// get_it 服务定位符
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:my_practice_project/tools/screen_helper.dart';

final getIt = GetIt.instance;

class ServiceLocator {

  static Future<void> setup() async{

  }

  static void contextSetup(BuildContext context) {
     ScreenHelper.setup(context);
  }
}
