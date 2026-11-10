import 'package:flutter/material.dart';

class ThemeNotifier extends ChangeNotifier{
  ThemeMode themeMode = ThemeMode.system;

  void setThemeMode(ThemeMode mode){
    themeMode = mode;
    notifyListeners();
  }

}