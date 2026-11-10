import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const String notificationsEnabled = 'notifications_enabled';

  static Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(notificationsEnabled, enabled);
  }

  static Future<bool> getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(notificationsEnabled) ?? true;
  }
}
