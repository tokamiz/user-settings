import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user/theme/theme_notifier.dart';

class ThemeModeButtons extends StatelessWidget {
  const ThemeModeButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Consumer<ThemeNotifier>(
        builder: (context, value, child) {
          return Wrap(
            alignment: WrapAlignment.spaceAround,
            children: [
              SizedBox(
                width: 100,
                child: Column(
                  children: [
                    Card(
                      color: value.themeMode == ThemeMode.light
                          ? Theme.of(context).colorScheme.primaryContainer
                          : null,
                      child: IconButton(
                        onPressed: () {
                          context.read<ThemeNotifier>().setThemeMode(
                            ThemeMode.light,
                          );
                        },
                        icon: Icon(Icons.light_mode),
                      ),
                    ),
                    Text(
                      'Hell',
                      style: TextStyle(
                        color: value.themeMode == ThemeMode.light
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: Column(
                  children: [
                    Card(
                      color: value.themeMode == ThemeMode.dark
                          ? Theme.of(context).colorScheme.primaryContainer
                          : null,
                      child: IconButton(
                        onPressed: () {
                          context.read<ThemeNotifier>().setThemeMode(
                            ThemeMode.dark,
                          );
                        },
                        icon: Icon(Icons.dark_mode),
                      ),
                    ),
                    Text(
                      'Dunkel',
                      style: TextStyle(
                        color: value.themeMode == ThemeMode.dark
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: Column(
                  children: [
                    Card(
                      color: value.themeMode == ThemeMode.system
                          ? Theme.of(context).colorScheme.primaryContainer
                          : null,
                      child: IconButton(
                        onPressed: () {
                          context.read<ThemeNotifier>().setThemeMode(
                            ThemeMode.system,
                          );
                        },
                        icon: Icon(Icons.settings_brightness),
                      ),
                    ),
                    Text(
                      'System',
                      style: TextStyle(
                        color: value.themeMode == ThemeMode.system
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
