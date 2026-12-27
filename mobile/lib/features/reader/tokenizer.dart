/// A piece of a sentence: a word the learner can tap, or the spaces and punctuation between words.
class Token {
  const Token(this.text, {required this.isWord});

  final String text;
  final bool isWord;

  @override
  bool operator ==(Object other) => other is Token && other.text == text && other.isWord == isWord;

  @override
  int get hashCode => Object.hash(text, isWord);

  @override
  String toString() => isWord ? 'word($text)' : 'gap($text)';
}

/// Letters with their marks (Hindi vowel signs) and digits, with apostrophes and hyphens inside a word ("aujourd'hui", "E-Auto").
final _word = RegExp(r"[\p{L}\p{M}\p{N}]+(?:['’\-][\p{L}\p{M}\p{N}]+)*", unicode: true);

/// Splits a sentence into words and gaps; joining all token texts gives the sentence back.
List<Token> tokenize(String sentence) {
  final tokens = <Token>[];
  var last = 0;
  for (final match in _word.allMatches(sentence)) {
    if (match.start > last) tokens.add(Token(sentence.substring(last, match.start), isWord: false));
    tokens.add(Token(match.group(0)!, isWord: true));
    last = match.end;
  }
  if (last < sentence.length) tokens.add(Token(sentence.substring(last), isWord: false));
  return tokens;
}
