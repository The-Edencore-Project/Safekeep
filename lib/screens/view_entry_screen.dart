// lib/screens/view_entry_screen.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../constants/text_styles.dart';
import '../models/memory_entry.dart';
import '../services/local_storage_service.dart';

class ViewEntryScreen extends StatefulWidget {
  const ViewEntryScreen({super.key});

  @override
  State<ViewEntryScreen> createState() => _ViewEntryScreenState();
}

class _ViewEntryScreenState extends State<ViewEntryScreen> {
  late MemoryEntry entry;
  final LocalStorageService storage = LocalStorageService();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    entry = ModalRoute.of(context)!.settings.arguments as MemoryEntry;
  }

  Future<void> deleteEntry() async {
    final all = await storage.loadEntries();
    all.removeWhere((e) => e.id == entry.id);
    await storage.saveEntries(all);
    if(mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafekeepColours.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(entry.title, style: SafekeepTextStyles.heading),
                  ),
                  IconButton(
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Remove this entry?'),
                          content: const Text('This cannot be undone.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                            TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Remove')),
                          ],
                        ),
                      );
                      if(confirm == true) await deleteEntry();
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.black38),
                  ),
                ],
              ),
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

