
import 'package:flutter/material.dart';

class AppThemeHelper{
  static final AppThemeHelper _instance = AppThemeHelper._internal();

  factory AppThemeHelper() => _instance;

  AppThemeHelper._internal();

  bool _isDark = false;
  bool get isDark => _isDark;
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void setIsDark(bool value){
    _isDark = value;
  }

  // bool get isDarkMode => Theme.of(context).brightness == Brightness.dark;
}
