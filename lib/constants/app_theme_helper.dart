
import 'package:flutter/material.dart';

class AppThemeHelper{
  static final AppThemeHelper _instance = AppThemeHelper._internal();

  factory AppThemeHelper() => _instance;

  AppThemeHelper._internal();

  ValueNotifier<bool> _isDark = ValueNotifier<bool>(false);

  ValueNotifier<bool> get isDark =>
      _isDark;

  ThemeMode get themeMode =>
      _isDark.value ? ThemeMode.dark : ThemeMode.light;

  void setIsDark(bool value) =>
      _isDark.value = value;

  // bool get isDarkMode => Theme.of(context).brightness == Brightness.dark;
}
