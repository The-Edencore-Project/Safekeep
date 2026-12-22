// lib/widgets/soft_button.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../constants/text_styles.dart';

class SoftButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const SoftButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical:14, horizontal:24),
          decoration: BoxDecoration(
            color: SafekeepColours.softAccent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(label, style: const TextStyle(
              color: Colors.white,
              fontSize:16,
              fontWeight: FontWeight.w300,
            )),
          ),
        ),
      ),
    );
  }
}
