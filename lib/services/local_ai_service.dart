// LocalAiService.dart
import 'package:flutter/services.dart';

class LocalAiService {
  // 🔒 Core rule: NEVER overwrite the user's original text
  // The AI ONLY returns an optional proposed rephrasing
  Future<String?> gentleHelp(String userOriginalText) async {
    // --------------------------
    // This is where you will later call your local Qwen2‑0.5B GGUF model
    // For now this is the safe placeholder
    // --------------------------
    const placeholderResponse = '''
[OPTIONAL SUGGESTION ONLY]
This is just an alternative way you *could* phrase this.
Your original words are completely preserved and sacred.
''';

    return placeholderResponse;
  }

  // 🛡️ EDENCORE VALIDATION LAYER
  // This MUST run BEFORE any suggestion is shown to the user
  bool edencoreValidate(String original, String proposedSuggestion) {
    // Rule 1: Suggestion must NOT try to "fix" or dismiss feelings
    final forbiddenPhrases = [
      'you shouldn\'t',
      'don\'t feel',
      'just',
      'get over',
      'it\'s not that bad',
    ];

    for (final phrase in forbiddenPhrases) {
      if (proposedSuggestion.toLowerCase().contains(phrase)) {
        return false;
      }
    }

    // Rule 2: It cannot replace the original; it is only an alternative
    // Rule 3: It must clearly label itself as an optional suggestion
    if (!proposedSuggestion.contains('[OPTIONAL SUGGESTION ONLY]')) {
      return false;
    }

    return true;
  }
}
