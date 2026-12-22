// lib/services/local_storage_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import '../models/memory_entry.dart';

class LocalStorageService {
  Future<String> get _localPath async {
    final Directory directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _entriesFile async {
    final String localPath = await _localPath;
    return File(path.join(localPath, 'safekeep_entries.json'));
  }

  Future<List<MemoryEntry>> loadEntries() async {
    try {
      final File file = await _entriesFile;
      final String contents = await file.readAsString();
      return (jsonDecode(contents) as List)
          .map((e) => MemoryEntry.fromMap(e))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveEntries(List<MemoryEntry> entries) async {
    final File file = await _entriesFile;
    final List<Map<String, dynamic>> mapped = entries.map((e) => e.toMap()).toList();
    await file.writeAsString(jsonEncode(mapped));
  }
}
