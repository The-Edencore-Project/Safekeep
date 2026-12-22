// lib/widgets/entry_card.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../constants/text_styles.dart';
import '../models/memory_entry.dart';

class EntryCard extends StatelessWidget {
  final MemoryEntry entry;
  final VoidCallback onTap;

  const EntryCard({
    super.key,
    required this.entry,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: SafekeepColours.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(entry.title, style: SafekeepTextStyles.body),
            const SizedBox(height: 6),
            Text(
              '${entry.createdAt.day}/${entry.createdAt.month}/${entry.createdAt.year}',
              style: SafekeepTextStyles.subtle,
            ),
          ],
        ),
      ),
    );
  }
}
