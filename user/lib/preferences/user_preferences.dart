import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const String notificationsEnabled = 'notifications_enabled';
  static const String selectedActivity = 'selected_activity';
  static const String currentFontSize = 'current_font_size';
  static const String userName = 'user_name';

  static Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(notificationsEnabled, enabled);
  }

  static Future<bool> getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(notificationsEnabled) ?? true;
  }

  static Future<void> setSelectedActivity(String activity) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(selectedActivity, activity);
  }

  static Future<String> getSelectedActivity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(selectedActivity) ?? 'Musik';
  }

  static Future<void> setCurrentFontSize(double fontSize) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(currentFontSize, fontSize);
  }

  static Future<double> getCurrentFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(currentFontSize) ?? 16.0;
  }

  static Future<void> setUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(userName, name);
  }

  static Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(userName) ?? '';
  }
}
