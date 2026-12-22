// lib/services/local_ai_service.dart

class LocalAiService {
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  Future<void> loadModel() async {
    _isLoaded = true;
  }

  Future<String> gentleHelp(String userText) async {
    // Placeholder for MVP, real GGUF inference later
    return 'This is where the quiet, gentle help will go.';
  }
}
