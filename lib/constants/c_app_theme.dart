import 'package:flutter/material.dart';
class CAppTheme {
// 品牌主橙 + 衍生色
  static const Color miPrimary = Color(0xFFFF6900);  // 主橙
  static const Color miSecondaryLight = Color(0xFFFF9850);
  static const Color miSecondaryLighter = Color(0xFFFFBA8A);

// 中性色
  static const Color miTextHigh = Color(0xFF333333);
  static const Color miTextMedium = Color(0xFF666666);
  static const Color miTextLow = Color(0xFF999999);
  static const Color miBackgroundLight = Color(0xFFFFFFFF);
  static const Color miBackgroundDark = Color(0xFF000000);
  static const Color miDividerLight = Color(0xFFEEEEEE);
  static const Color miDividerDark = Color(0xFF222222);

  final ThemeData miThemeLight = ThemeData(
    brightness: Brightness.light,
    primaryColor: miPrimary,
    scaffoldBackgroundColor: miBackgroundLight,
    canvasColor: miBackgroundLight,
    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: miBackgroundLight,
      foregroundColor: miTextHigh,
      elevation: 0,
      iconTheme: IconThemeData(color: miTextHigh),
      titleTextStyle: TextStyle(color: miTextHigh, fontSize: 18, fontWeight: FontWeight.w600),
    ),
    // 文本
    textTheme: TextTheme(
      displayLarge: TextStyle(color: miTextHigh),
      titleLarge: TextStyle(color: miTextHigh),
      bodyLarge: TextStyle(color: miTextHigh),
      bodyMedium: TextStyle(color: miTextMedium),
      titleMedium: TextStyle(color: miTextMedium),
      titleSmall: TextStyle(color: miTextLow),
    ),
    // 按钮
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: miPrimary,
        foregroundColor: miBackgroundLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: miPrimary),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: miPrimary,
        side: BorderSide(color: miPrimary),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: miPrimary,
      foregroundColor: miBackgroundLight,
    ),
    // Divider / Card
    dividerColor: miDividerLight,
    cardColor: miBackgroundLight,
    iconTheme: IconThemeData(color: miTextHigh),
    colorScheme: ColorScheme.light(
      primary: miPrimary,
      secondary: miSecondaryLight,
      background: miBackgroundLight,
      onPrimary: miBackgroundLight,
      onSurface: miTextHigh,
      onBackground: miTextHigh,
    ),
  );

  final ThemeData miThemeDark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: miPrimary,
    scaffoldBackgroundColor: miBackgroundDark,
    canvasColor: miBackgroundDark,
    appBarTheme: AppBarTheme(
      backgroundColor: miBackgroundDark,
      foregroundColor: miPrimary,
      elevation: 0,
      iconTheme: IconThemeData(color: miPrimary),
      titleTextStyle: TextStyle(color: miPrimary, fontSize: 18, fontWeight: FontWeight.w600),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(color: miPrimary),
      titleLarge: TextStyle(color: miPrimary),
      bodyLarge: TextStyle(color: Colors.white70),
      bodyMedium: TextStyle(color: Colors.white60),
      titleMedium: TextStyle(color: Colors.white60),
      titleSmall: TextStyle(color: Colors.white54),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: miPrimary,
        foregroundColor: miBackgroundDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: miPrimary),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: miPrimary,
        side: BorderSide(color: miPrimary),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: miPrimary,
      foregroundColor: miBackgroundDark,
    ),
    dividerColor: miDividerDark,
    cardColor: Color(0xFF111111),
    iconTheme: IconThemeData(color: Colors.white70),
    colorScheme: ColorScheme.dark(
      primary: miPrimary,
      secondary: miSecondaryLight,
      background: miBackgroundDark,
      onPrimary: miBackgroundDark,
      onSurface: Colors.white,
      onBackground: Colors.white70,
    ),
  );

}
