
import 'dart:ui';

import 'package:flutter/material.dart';

class CTheme {
  CTheme._();
// 小米主橙色（Brand Orange）
  static const Color miOrange = Color(0xFFFF6900); // #FF6900

// 常用中性色
  static const Color miWhite = Color(0xFFFFFFFF);
  static const Color miBlack = Color(0xFF000000);
  static const Color miGrayDark = Color(0xFF4D4D4D); // 文本深灰（参考品牌资料）

  /// 小米风格 — Light (白底) 主题
  final ThemeData miLightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: miOrange,
    scaffoldBackgroundColor: miWhite,
    canvasColor: miWhite,
    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: miWhite,
      foregroundColor: miBlack,
      elevation: 0,
      iconTheme: IconThemeData(color: miBlack),
      titleTextStyle: TextStyle(
        color: miBlack,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    // Text
    textTheme: TextTheme(
      displayLarge: TextStyle(color: miBlack),
      titleLarge: TextStyle(color: miBlack),
      bodyLarge: TextStyle(color: miGrayDark),
      bodyMedium: TextStyle(color: miGrayDark),
    ),
    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: miOrange,
        foregroundColor: miWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: miOrange),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: miOrange,
      foregroundColor: miWhite,
      elevation: 2,
    ),
    // Divider / card
    dividerColor: Colors.grey.shade200,
    cardColor: miWhite,
    iconTheme: IconThemeData(color: miGrayDark),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: miOrange,
      secondary: miOrange,
      background: miWhite,
      brightness: Brightness.light,
    ),
  );

  /// 小米风格 — Dark (黑底) 主题
  final ThemeData miDarkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: miOrange,
    scaffoldBackgroundColor: miBlack,
    canvasColor: miBlack,
    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: miOrange,
      elevation: 0,
      iconTheme: IconThemeData(color: miOrange),
      titleTextStyle: TextStyle(
        color: miOrange,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    // Text
    textTheme: TextTheme(
      displayLarge: TextStyle(color: miWhite),
      titleLarge: TextStyle(color: miWhite),
      bodyLarge: TextStyle(color: Colors.white70),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: miOrange,
        foregroundColor: miWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: miOrange),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: miOrange,
      foregroundColor: miWhite,
      elevation: 2,
    ),
    // Divider / card
    dividerColor: Colors.white10,
    cardColor: Color(0xFF0A0A0A),
    iconTheme: IconThemeData(color: Colors.white70),
    colorScheme: ColorScheme.fromSwatch(brightness: Brightness.dark).copyWith(
      primary: miOrange,
      secondary: miOrange,
      background: miBlack,
      brightness: Brightness.dark,
    ),
  );

}
