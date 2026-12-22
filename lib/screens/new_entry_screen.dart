// lib/screens/new_entry_screen.dart
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../constants/colours.dart';
import '../widgets/quiet_header.dart';
import '../widgets/soft_button.dart';
import '../models/memory_entry.dart';
import '../services/local_storage_service.dart';

class NewEntryScreen extends StatefulWidget {
  const NewEntryScreen({super.key});

  @override
  State<NewEntryScreen> createState() => _NewEntryScreenState();
}

class _NewEntryScreenState extends State<NewEntryScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final LocalStorageService storage = LocalStorageService();

  Future<void> save() async {
    final entry = MemoryEntry(
      id: const Uuid().v4(),
      createdAt: DateTime.now(),
      title: _titleController.text,
      body: _bodyController.text,
    );
    final all = await storage.loadEntries();
    all.add(entry);
    await storage.saveEntries(all);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafekeepColours.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const QuietHeader(title: 'New entry'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(hintText: 'Title'),
                ),
              ),
              const SizedBox(height:16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _bodyController,
                  maxLines: null,
                  decoration: const InputDecoration(hintText: 'Write here...'),
                ),
              ),
              const SizedBox(height:32),
              SoftButton(label: 'Save', onTap: save),
              const SizedBox(height:32),
            ],
          ),
        ),
      ),
    );
  }
}
