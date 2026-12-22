// lib/screens/view_entry_screen.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../constants/text_styles.dart';
import '../models/memory_entry.dart';

class ViewEntryScreen extends StatelessWidget {
  const ViewEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MemoryEntry entry = ModalRoute.of(context)!.settings.arguments as MemoryEntry;

    return Scaffold(
      backgroundColor: SafekeepColours.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.title, style: SafekeepTextStyles.heading),
              const SizedBox(height: 12),
              Text(
                '${entry.createdAt.day}/${entry.createdAt.month}/${entry.createdAt.year}',
                style: SafekeepTextStyles.subtle,
              ),
              const SizedBox(height: 32),
              Text(entry.body, style: SafekeepTextStyles.body),
            ],
          ),
        ),
      ),
    );
  }
}
