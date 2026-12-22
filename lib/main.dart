// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/new_entry_screen.dart';
import 'screens/view_entry_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const SafekeepApp());
}

class SafekeepApp extends StatelessWidget {
  const SafekeepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safekeep',
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/new': (context) => const NewEntryScreen(),
        '/view': (context) => const ViewEntryScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
