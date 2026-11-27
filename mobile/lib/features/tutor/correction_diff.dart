import '../reader/tokenizer.dart';

/// Splits [corrected] into tokens and marks the words that are new compared with [original]
/// (case-insensitive; a word repeated more often than in the original counts as new), so the screen can
/// highlight what the tutor changed. Plain code, no model.
List<({String text, bool changed})> correctedWords(String original, String corrected) {
  final left = <String, int>{};
  for (final t in tokenize(original)) {
    if (t.isWord) left.update(t.text.toLowerCase(), (n) => n + 1, ifAbsent: () => 1);
  }
  bool take(String word) {
    final n = left[word] ?? 0;
    if (n == 0) return false;
    left[word] = n - 1;
    return true;
  }

  return [
    for (final t in tokenize(corrected)) (text: t.text, changed: t.isWord && !take(t.text.toLowerCase())),
  ];
}
