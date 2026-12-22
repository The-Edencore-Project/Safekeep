// lib/services/ai_download_service.dart
import 'dart:io';
import 'package:http/http.dart' as http;

class AiDownloadService {
  Future<bool> hasEnoughRam() async {
    // Simple placeholder for MVP
    return true;
  }

  Future<void> downloadModel(String url, String savePath) async {
    final response = await http.get(Uri.parse(url));
    final file = File(savePath);
    await file.writeAsBytes(response.bodyBytes);
  }
}
