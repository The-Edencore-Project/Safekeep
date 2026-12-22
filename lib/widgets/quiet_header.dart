// lib/widgets/quiet_header.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../constants/text_styles.dart';

class QuietHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const QuietHeader({
    super.key,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: SafekeepTextStyles.heading),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(subtitle!, style: SafekeepTextStyles.subtle),
            ),
        ],
      ),
    );
  }
}
