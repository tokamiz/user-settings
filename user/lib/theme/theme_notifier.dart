import 'package:flutter/material.dart';
import 'package:user/preferences/user_preferences.dart';

class ThemeNotifier extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.system;

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode = mode;
    notifyListeners();
    await UserPreferences.setThemenMode(mode);
  }

  Future<void> loadThemeMode() async {
    themeMode = await UserPreferences.getThemenMode();
    notifyListeners();
  }
}
