import 'package:flutter/material.dart';
import 'package:user/user_dropdown_menu.dart';
import 'package:user/user_name.dart';
import 'package:user/user_slider.dart';

class UserSettings extends StatefulWidget {
  const UserSettings({super.key});

  @override
  State<UserSettings> createState() => _UserSettingsState();
}

class _UserSettingsState extends State<UserSettings> {
  double currentFontSize = 12.0;

  final List<String> activities = [
    'Sport',
    'Musik',
    'Malerei',
    'Theater',
    'Kino',
  ];
  String selectedActivity = 'Musik';

  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.all(16),
          width: 600,
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    spacing: 16,
                    children: [
                      UserName(),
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
                          onChanged: (value) {
                            setState(() {
                              notificationsEnabled = value;
                            });
                          },
                        ),
                      ),
                      Divider(thickness: 1),
                      Text('Lieblings-Kategorie'),
                      UserDropdownMenu(
                        menuItems: activities,
                        selectedItem: selectedActivity,
                        onChanged: (String? newValue) => setState(() {
                          selectedActivity = newValue!;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Schriftgröße'),
                      UserSlider(
                        currentValue: currentFontSize,
                        divisionsSize: 12,
                        minValue: 12,
                        maxValue: 24,
                        onChanged: (value) {
                          setState(() {
                            currentFontSize = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
