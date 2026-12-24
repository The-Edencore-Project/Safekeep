import 'package:llamadart/llamadart.dart';

class LocalAiService {
  LlamaEngine? _engine;

  Future<void> loadModel(String modelPath) async {
    _engine = LlamaEngine(LlamaBackend());
    await _engine!.loadModel(modelPath);
  }

  Future<String?> gentleHelp(String userOriginalText) async {
    if (_engine == null) return null;
    final String prompt =
        '<|im_start|>user\nProvide only one gentle alternative way to phrase this, do NOT change the meaning, do NOT try to fix their feelings: $userOriginalText<|im_end|>\n<|im_start|>assistant\n';
    final StringBuffer buffer = StringBuffer();
    await for (final String token in _engine!.generate(prompt)) {
      buffer.write(token);
    }
    final String rawResponse = buffer.toString().trim();
    final String finalProposal = '[OPTIONAL SUGGESTION ONLY]\n$rawResponse';
    if (edencoreValidate(userOriginalText, finalProposal)) {
      return finalProposal;
    }
    return null;
  }

  bool edencoreValidate(String original, String proposedSuggestion) {
    final List<String> forbiddenPhrases = [
      'you shouldn\'t',
      'don\'t feel',
      'just',
      'get over',
      'it\'s not that bad',
    ];
    for (final String phrase in forbiddenPhrases) {
      if (proposedSuggestion.toLowerCase().contains(phrase)) {
        return false;
      }
    }
    if (!proposedSuggestion.contains('[OPTIONAL SUGGESTION ONLY]')) {
      return false;
    }
    return true;
  }

  Future<void> dispose() async {
    await _engine?.dispose();
  }
}
