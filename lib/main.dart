import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_practice_project/extension.dart';
import 'package:my_practice_project/routers/app_router.dart';
import 'common/di/service_locator.dart';
import 'constants/app_theme_helper.dart';
import 'constants/c_app_theme.dart';
const KPadding = 16.0;

void main() {
  runZonedGuarded(() async{
   await ServiceLocator.setup();
    runApp(const MyApp());
  }, (error, stackTrace) {
    print('Caught error: $error');
    print('Stack trace: $stackTrace');
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppThemeHelper().isDark.CBuild(
      builder: (context, value, child) {
        return MaterialApp.router(
          routerConfig: AppRouterHelper.routes,
          title: 'Project',
          theme: CAppTheme().miThemeDark,
          darkTheme: CAppTheme().miThemeLight,
          themeMode: AppThemeHelper().themeMode,
          debugShowCheckedModeBanner: false,
        );
      },
    );
   //  return MaterialApp.router(
   //   routerConfig: AppRouterHelper.routes,
   //   title: 'Project',
   //   theme: CAppTheme().miThemeDark,
   //   darkTheme: CAppTheme().miThemeLight,
   //   themeMode: AppThemeHelper().themeMode,
   //   debugShowCheckedModeBanner: false,
   // );
  }
}



