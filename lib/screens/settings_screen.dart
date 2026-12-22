// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../widgets/quiet_header.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafekeepColours.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            QuietHeader(title: 'Settings'),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'The quiet helper can be enabled here in a future update.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
