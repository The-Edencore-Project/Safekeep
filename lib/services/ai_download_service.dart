import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class AiDownloadService {
  bool isModelDownloaded = false;
  String? localModelPath;
  static const String modelRemoteUrl =
      'https://huggingface.co/Qwen/Qwen2-0.5B-Instruct-GGUF/resolve/main/qwen2-0_5b-instruct-q4_k_m.gguf';

  Future<String> getLocalModelFilePath() async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    return '${appDir.path}/qwen2-0_5b-instruct-q4_k_m.gguf';
  }

  Future<void> checkLocalModel() async {
    final String path = await getLocalModelFilePath();
    final File modelFile = File(path);
    isModelDownloaded = await modelFile.exists();
    if (isModelDownloaded) {
      localModelPath = path;
    } else {
      localModelPath = null;
    }
  }

  Future<void> downloadModel() async {
    final String savePath = await getLocalModelFilePath();
    final Uri uri = Uri.parse(modelRemoteUrl);
    final http.Response response = await http.get(uri);
    final File outputFile = File(savePath);
    await outputFile.writeAsBytes(response.bodyBytes);
    await checkLocalModel();
  }
}
