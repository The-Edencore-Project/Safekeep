// lib/models/memory_entry.dart
import 'dart:convert';

class MemoryEntry {
  final String id;
  final DateTime createdAt;
  final String title;
  final String body;

  MemoryEntry({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.body,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'title': title,
      'body': body,
    };
  }

  factory MemoryEntry.fromMap(Map<String, dynamic> map) {
    return MemoryEntry(
      id: map['id'],
      createdAt: DateTime.parse(map['createdAt']),
      title: map['title'],
      body: map['body'],
    );
  }

  String toJson() => json.encode(toMap());

  factory MemoryEntry.fromJson(String source) =>
      MemoryEntry.fromMap(json.decode(source));
}
