
import '../../../helper/data_preferences_helper.dart';

class DiLocalDataStore{
  static Future<void> setup() async{
     /// 初始化本地数据存储
     await DataPreferencesHelper.setup();

     /// 后续可能会初始化Sqlite数据库
   }
}
