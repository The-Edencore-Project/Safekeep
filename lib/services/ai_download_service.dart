// AiDownloadService.dart
class AiDownloadService {
  // 📥 This will handle downloading your local GGUF model from Hugging Face
  bool isModelDownloaded = false;
  String? localModelPath;

  Future<void> checkLocalModel() async {
    // Later: check device storage for Qwen2‑0.5B‑Instruct.Q4_K_M.gguf
    isModelDownloaded = false;
    localModelPath = null;
  }
}
