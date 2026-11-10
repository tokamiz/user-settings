import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user/theme/theme_notifier.dart';
import 'package:user/user_dropdown_menu.dart';
import 'package:user/user_name.dart';
import 'package:user/user_slider.dart';
import 'package:user/preferences/user_preferences.dart';

class UserSettings extends StatefulWidget {
  const UserSettings({super.key});

  @override
  State<UserSettings> createState() => _UserSettingsState();
}

class _UserSettingsState extends State<UserSettings> {
  Future<void> _loadValuesFromPreferences() async {
    final enabled = await UserPreferences.getNotificationsEnabled();
    final activity = await UserPreferences.getSelectedActivity();
    final fontSize = await UserPreferences.getCurrentFontSize();
    final name = await UserPreferences.getUserName();
    if (!mounted) return;

    setState(() {
      notificationsEnabled = enabled;
      selectedActivity = activity;
      currentFontSize = fontSize;
      userName = name;
    });
  }

  bool notificationsEnabled = true;
  int _resetCounter = 0;

  final List<String> activities = [
    'Sport',
    'Musik',
    'Malerei',
    'Theater',
    'Kino',
  ];
  String selectedActivity = 'Musik';

  double currentFontSize = 16.0;

  String userName = '';

  @override
  void initState() {
    super.initState();
    _loadValuesFromPreferences();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      width: 600,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Benutzername: ${userName.isNotEmpty ? userName : "bitte den Namen eintragen"}'),
                  Text('Benachrichtigungen: ${notificationsEnabled ? "aktiviert" : "deaktiviert"}'),
                  Text('Lieblings-Kategorie: $selectedActivity'),
                  Text('Gewünschte Schriftgröße: ${currentFontSize.round()}'),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 16,
                children: [
                  UserName(
                    key: ValueKey(_resetCounter),
                    onSaved: (name) {
                      setState(() {
                        userName = name;
                      });
                    },
                  ),
                  Divider(thickness: 1),
                  ListTile(
                    title: Text(
                      'Benachrichtigungen aktiviert',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Switch(
                      value: notificationsEnabled,
                      onChanged: (value) async {
                        setState(() {
                          notificationsEnabled = value;
                        });
                        await UserPreferences.setNotificationsEnabled(value);
                      },
                    ),
                  ),
                  Divider(thickness: 1),
                  Text('Lieblings-Kategorie'),
                  UserDropdownMenu(
                    menuItems: activities,
                    selectedItem: selectedActivity,
                    onChanged: (String? value) async {
                      setState(() {
                        selectedActivity = value!;
                      });
                      await UserPreferences.setSelectedActivity(value!);
                    },
                  ),
                  Divider(thickness: 1),
                  Text('Schriftgröße'),
                  UserSlider(
                    currentValue: currentFontSize,
                    divisionsSize: 12,
                    minValue: 12,
                    maxValue: 24,
                    onChanged: (value) async {
                      setState(() {
                        currentFontSize = value;
                      });
                      await UserPreferences.setCurrentFontSize(value);
                    },
                  ),
                  Divider(thickness: 1),
                  ElevatedButton(
                    onPressed: () async {
                      await UserPreferences.resetAllSettings();
                      await _loadValuesFromPreferences();
                      if (!context.mounted) return;

                      context.read<ThemeNotifier>().loadThemeMode();
                      setState(() {
                        _resetCounter++;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Alle Einstellungen wurden zurückgesetzt.',
                          ),
                        ),
                      );
                    },
                    child: Text('Alle Einstellungen zurücksetzen'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
