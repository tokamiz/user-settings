import 'package:flutter/material.dart';
import 'package:user/user_dropdown_menu.dart';
import 'package:user/user_slider.dart';

class UserSettings extends StatefulWidget {
  const UserSettings({super.key});

  @override
  State<UserSettings> createState() => _UserSettingsState();
}

class _UserSettingsState extends State<UserSettings> {
  double currentFontSize = 12.0;

  final List<String> activities = ['Sport', 'Musik', 'Malerei', 'Theater', 'Kino'];
  String selectedActivity = 'Musik';

  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListTile(
                  title: Text(
                    'Benachrichtigungen aktiviert',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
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
              ),
            ),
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
            UserDropdownMenu(
              menuItems: activities,
              selectedItem: selectedActivity,
              onChanged: (String? newValue) => setState(() {
                selectedActivity = newValue!;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
