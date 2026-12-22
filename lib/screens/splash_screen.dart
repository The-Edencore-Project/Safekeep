// lib/screens/splash_screen.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../constants/text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafekeepColours.background,
      body: const Center(
        child: Text(
          'Safekeep',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w300,
            color: SafekeepColours.textPrimary,
          ),
        ),
      ),
    );
  }
}
