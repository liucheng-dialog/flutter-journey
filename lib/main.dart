import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_practice_project/route/go_router.dart';

import 'di/service_locator.dart';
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
    return MaterialApp.router(
     routerConfig: GoRouterHelper.routes,
     title: 'PROJECT',
     theme: ThemeData(
       colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
       useMaterial3: true,
     ),
   );
  }
}



