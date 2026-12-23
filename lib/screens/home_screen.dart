// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../constants/colours.dart';
import '../widgets/quiet_header.dart';
import '../widgets/entry_card.dart';
import '../widgets/soft_button.dart';
import '../models/memory_entry.dart';
import '../services/local_storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LocalStorageService storage = LocalStorageService();
  List<MemoryEntry> entries = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final loaded = await storage.loadEntries();
    if (mounted) {
      setState(() {
        entries = loaded;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafekeepColours.background,
      body: SafeArea(
        child: Column(
          children: [
            const QuietHeader(title: 'Safekeep', subtitle: 'Your quiet notebook'),
            Expanded(
              child: entries.isEmpty
                  ? const Center(child: Text('No entries yet.'))
                  : ListView.builder(
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        return EntryCard(
                          entry: entries[index],
                          onTap: () {
                            Navigator.pushNamed(context, '/view', arguments: entries[index]);
                          },
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            SoftButton(
              label: 'Write something',
              onTap: () async {
                await Navigator.pushNamed(context, '/new');
                // ← This line tells the home screen to RELOAD after saving
                load();
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
