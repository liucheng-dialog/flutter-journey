
import 'package:my_practice_project/common/di/service_locator.dart';

/// 有两种存储方式 默认使用 DataStorePreferences
/// 1. DataStorePreferences
/// 2. AndroidSharedPreferences
/// https://developer.android.com/topic/libraries/architecture/datastore?hl=zh-cn

class DataPreferencesHelper {
  static Future<void> setup() async{
    getIt.registerSingleton<DataPreferencesHelper>(DataPreferencesHelper());
  }
}