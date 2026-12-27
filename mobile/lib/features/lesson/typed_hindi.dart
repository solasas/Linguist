import '../../core/romanize.dart';
import '../reader/tokenizer.dart';

/// The Hindi word a learner meant when they typed it in English letters ("kisaan" or "kisan" → किसान), looked up
/// among the words of the story because the server grades the original spelling. When several words sound alike, the
/// one that fits the gap wins. Text that matches nothing, or is already in the script, is returned as typed.
String typedHindi(String typed, {required String sentenceWithBlank, required List<String> sentences}) {
  final answer = typed.trim();
  if (answer.isEmpty || hasDevanagari(answer) || !hasDevanagari(sentenceWithBlank)) return answer;
  final words = {
    for (final s in sentences)
      for (final t in tokenize(s))
        if (t.isWord && hasDevanagari(t.text)) t.text,
  };
  bool fits(String word) {
    final filled = sentenceWithBlank.replaceFirst('___', word).trim();
    return sentences.any((s) => s.contains(filled));
  }

  for (final same in [
    (String w) => romanize(w) == answer.toLowerCase(),
    (String w) => _sound(romanize(w)) == _sound(answer),
  ]) {
    final matches = words.where(same).toList();
    if (matches.isNotEmpty) return matches.firstWhere(fits, orElse: () => matches.first);
  }
  return answer;
}

/// Evens out the ways people spell the same Hindi word: kisaan/kisan, vaapsi/wapsi, nahin/nahi, zyaada/jyada.
String _sound(String latin) {
  var s = latin.toLowerCase().replaceAll(RegExp('[^a-z]'), '');
  const same = {'ee': 'i', 'oo': 'u', 'ei': 'e', 'w': 'v', 'ph': 'f', 'z': 'j', 'q': 'k', 'chh': 'ch'};
  same.forEach((from, to) => s = s.replaceAll(from, to));
  s = s.replaceAllMapped(RegExp(r'(.)\1+'), (m) => m[1]!);
  return s.length > 4 ? s.replaceFirst(RegExp(r'(?<=[aeiou])n$'), '') : s;
}
