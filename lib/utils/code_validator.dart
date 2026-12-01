class CodeValidator {
  /// Normalisiert typografische Anführungszeichen und führende/abschließende Leerzeichen.
  static String normalizeBasic(String input) {
    return input
        .trim()
        .replaceAll('„', '"')
        .replaceAll('“', '"')
        .replaceAll('”', '"')
        .replaceAll('’', "'")
        .replaceAll('‘', "'");
  }

  /// Normalisiert C-Code-Whitespace außerhalb von String- und Char-Literalen,
  /// sodass z. B. `scanf("%d", &port);` und `scanf("%d",&port);` gleichermaßen als korrekt gelten,
  /// während Leerzeichen innerhalb von `"Hallo Welt"` exakt erhalten bleiben.
  static String normalizeCCode(String input) {
    final basic = normalizeBasic(input);
    final buffer = StringBuffer();
    bool inDoubleQuote = false;
    bool inSingleQuote = false;
    bool escaped = false;

    // Schritt 1: Mehrfache Leerzeichen außerhalb von Strings auf ein einzelnes Leerzeichen reduzieren
    bool prevWasSpace = false;
    for (int i = 0; i < basic.length; i++) {
      final ch = basic[i];

      if (escaped) {
        buffer.write(ch);
        escaped = false;
        prevWasSpace = false;
        continue;
      }

      if (ch == r'\' && (inDoubleQuote || inSingleQuote)) {
        buffer.write(ch);
        escaped = true;
        prevWasSpace = false;
        continue;
      }

      if (ch == '"' && !inSingleQuote) {
        inDoubleQuote = !inDoubleQuote;
        buffer.write(ch);
        prevWasSpace = false;
        continue;
      }

      if (ch == "'" && !inDoubleQuote) {
        inSingleQuote = !inSingleQuote;
        buffer.write(ch);
        prevWasSpace = false;
        continue;
      }

      if (inDoubleQuote || inSingleQuote) {
        buffer.write(ch);
        prevWasSpace = false;
      } else {
        if (ch == ' ' || ch == '\t' || ch == '\n' || ch == '\r') {
          if (!prevWasSpace) {
            buffer.write(' ');
            prevWasSpace = true;
          }
        } else {
          buffer.write(ch);
          prevWasSpace = false;
        }
      }
    }

    // Schritt 2: Optionale Leerzeichen rund um C-Trennzeichen außerhalb von Strings vereinheitlichen
    final collapsed = buffer.toString();
    final result = StringBuffer();
    inDoubleQuote = false;
    inSingleQuote = false;
    escaped = false;

    const punctuation = {'(', ')', '[', ']', '{', '}', ',', ';'};

    for (int i = 0; i < collapsed.length; i++) {
      final ch = collapsed[i];

      if (escaped) {
        result.write(ch);
        escaped = false;
        continue;
      }
      if (ch == r'\' && (inDoubleQuote || inSingleQuote)) {
        result.write(ch);
        escaped = true;
        continue;
      }
      if (ch == '"' && !inSingleQuote) {
        inDoubleQuote = !inDoubleQuote;
        result.write(ch);
        continue;
      }
      if (ch == "'" && !inDoubleQuote) {
        inSingleQuote = !inSingleQuote;
        result.write(ch);
        continue;
      }

      if (!inDoubleQuote && !inSingleQuote && ch == ' ') {
        final prev = i > 0 ? collapsed[i - 1] : '';
        final next = i + 1 < collapsed.length ? collapsed[i + 1] : '';
        // Behalte Leerzeichen nur zwischen Bezeichnern/Schlüsselwörtern (z. B. `int main`, `return 0`)
        final prevIsWord = _isWordChar(prev);
        final nextIsWord = _isWordChar(next);
        if (punctuation.contains(prev) || punctuation.contains(next)) {
          continue;
        }
        if (prevIsWord && nextIsWord) {
          result.write(' ');
          continue;
        }
        // Um Operatoren wie =, ==, +, <, >, &, && herum ebenfalls Leerzeichen ignorieren
        if (!prevIsWord || !nextIsWord) {
          continue;
        }
      }

      result.write(ch);
    }

    return result.toString().trim();
  }

  static bool _isWordChar(String ch) {
    if (ch.isEmpty) return false;
    final code = ch.codeUnitAt(0);
    return (code >= 48 && code <= 57) || // 0-9
        (code >= 65 && code <= 90) || // A-Z
        (code >= 97 && code <= 122) || // a-z
        code == 95 || // _
        code == 35; // #
  }

  /// Prüft deterministisch, ob eine Benutzereingabe mit einer der akzeptierten Lösungen übereinstimmt.
  static bool checkExactAnswer({
    required String userInput,
    required List<String> acceptedAnswers,
    bool caseSensitive = true,
    bool normalizeCWhitespace = false,
  }) {
    if (userInput.trim().isEmpty) return false;

    for (final candidate in acceptedAnswers) {
      if (normalizeCWhitespace) {
        String normUser = normalizeCCode(userInput);
        String normCand = normalizeCCode(candidate);
        if (!caseSensitive) {
          normUser = normUser.toLowerCase();
          normCand = normCand.toLowerCase();
        }
        if (normUser == normCand) return true;
      } else {
        String normUser = normalizeBasic(userInput);
        String normCand = normalizeBasic(candidate);
        if (!caseSensitive) {
          normUser = normUser.toLowerCase();
          normCand = normCand.toLowerCase();
        }
        if (normUser == normCand) return true;
      }
    }
    return false;
  }
}
