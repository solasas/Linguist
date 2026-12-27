import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/reader/speech.dart';
import 'package:linguist/features/reader/tokenizer.dart';

void main() {
  test('Hindi words keep their vowel signs', () {
    final words = tokenize('किसानों की योजनाएं हैं।').where((t) => t.isWord).map((t) => t.text);
    expect(words, ['किसानों', 'की', 'योजनाएं', 'हैं']);
  });

  List<String> words(String s) => tokenize(s).where((t) => t.isWord).map((t) => t.text).toList();

  test('splits words from spaces and punctuation', () {
    expect(tokenize('Die Bahn, bitte!'), const [
      Token('Die', isWord: true), Token(' ', isWord: false), Token('Bahn', isWord: true),
      Token(', ', isWord: false), Token('bitte', isWord: true), Token('!', isWord: false),
    ]);
  });

  test('keeps umlauts, accents, apostrophes and hyphens inside words', () {
    expect(words('„Grüße“ aus Köln: E-Auto für 20 Euro.'), ['Grüße', 'aus', 'Köln', 'E-Auto', 'für', '20', 'Euro']);
    expect(words("Aujourd'hui, l’été arrive."), ["Aujourd'hui", 'l’été', 'arrive']);
  });

  test('joining the tokens gives the sentence back', () {
    const s = '  Er sagt: „Das – ehrlich – geht nicht.“ ';
    expect(tokenize(s).map((t) => t.text).join(), s);
    expect(tokenize(''), isEmpty);
  });

  test('speech uses the article language and the platform\'s normal rate', () {
    expect(ttsLocale('de'), 'de-DE');
    expect(ttsLocale('fr'), 'fr-FR');
    expect(ttsLocale('hi'), 'hi-IN');
    expect(ttsRate(1.0, platform: TargetPlatform.android), 1.0);
    expect(ttsRate(0.75, platform: TargetPlatform.android), 0.75);
    expect(ttsRate(1.0, platform: TargetPlatform.iOS), 0.5);
    expect(ttsRate(0.75, platform: TargetPlatform.iOS), 0.375);
  });
}
