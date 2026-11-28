import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../design/tokens.dart';
import '../features/vocabulary/vocabulary_repository.dart';

/// Lower-case forms (as written and dictionary form) of the learner's saved words; empty until loaded.
final savedWordFormsProvider = Provider<Set<String>>((ref) {
  final words = ref.watch(vocabularyProvider).value?.words ?? const [];
  return {
    for (final w in words) ...[w.surfaceForm.toLowerCase(), w.lemma.toLowerCase(), w.headword.toLowerCase()],
  }..remove('');
});

final _wordPattern = RegExp(r"[\p{L}\p{M}'’-]+", unicode: true);

/// [text] as spans, with saved words marked by the highlighter colour. Returns one plain span when none match.
TextSpan markSavedWords(String text, Set<String> saved, {TextStyle? style}) {
  if (saved.isEmpty) return TextSpan(text: text, style: style);
  final spans = <TextSpan>[];
  var last = 0;
  for (final m in _wordPattern.allMatches(text)) {
    if (!saved.contains(m.group(0)!.toLowerCase())) continue;
    if (m.start > last) spans.add(TextSpan(text: text.substring(last, m.start)));
    spans.add(TextSpan(text: m.group(0), style: const TextStyle(decoration: TextDecoration.underline, decorationColor: Signal.signal, decorationThickness: 2)));
    last = m.end;
  }
  if (spans.isEmpty) return TextSpan(text: text, style: style);
  if (last < text.length) spans.add(TextSpan(text: text.substring(last)));
  return TextSpan(style: style, children: spans);
}
