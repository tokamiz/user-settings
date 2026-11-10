import 'package:flutter/material.dart';
import 'package:user/theme/app_theme.dart';
import 'package:user/theme/theme_notifier.dart';
import 'package:user/theme_mode_buttons.dart';
import 'package:user/user_settings.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, notifier, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: notifier.themeMode,
          home: Scaffold(
            body: Center(
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 30, horizontal: 10),
                width: 600,
                child: ListView(
                  children: [ThemeModeButtons(), 
                  UserSettings()]
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
