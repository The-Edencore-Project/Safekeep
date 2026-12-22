// lib/constants/text_styles.dart
import 'package:flutter/material.dart';
import 'colours.dart';

class SafekeepTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w400,
    color: SafekeepColours.textPrimary,
    height: 1.3,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    color: SafekeepColours.textPrimary,
    height: 1.6,
  );

  static const TextStyle subtle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: SafekeepColours.textSecondary,
    height: 1.5,
  );
}
