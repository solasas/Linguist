/// Hindi in English letters the way people type it in messages (किसान → kisaan), in plain code, for learners
/// who can't read Devanagari.
///
/// Long vowels are written aa, ee, oo inside a word and a, i, u at its end (सरकारी → sarkaari); a nasal vowel gets
/// an n. The unwritten "a" after a consonant is dropped where speakers drop it: at the end of a word and between a
/// spoken syllable and a consonant with its own vowel (सरकार → sarkaar). That rule is right for most words but not
/// all; compounds are where it goes wrong. English words and well-known names get their usual spelling instead
/// (hindi_english.dart).
library;

import 'hindi_english.dart';

final _devanagariWord = RegExp(r'[\u0900-\u0963\u0970-\u097F]+');
final _devanagari = RegExp(r'[\u0900-\u097F]');

/// Very common words whose everyday spelling is not what the rules give.
const _usual = {
  'में': 'mein', 'मैं': 'main', 'यह': 'yeh', 'वह': 'woh', 'गई': 'gayi', 'नई': 'nayi', 'पहले': 'pehle', 'पहला': 'pehla',
  'पहली': 'pehli', 'कहना': 'kehna', 'रहना': 'rehna', 'शहर': 'shehar', 'आई': 'aayi', 'बैंकों': 'bankon',
};

const _consonants = {
  'क': 'k', 'ख': 'kh', 'ग': 'g', 'घ': 'gh', 'ङ': 'n', 'च': 'ch', 'छ': 'chh', 'ज': 'j', 'झ': 'jh', 'ञ': 'n',
  'ट': 't', 'ठ': 'th', 'ड': 'd', 'ढ': 'dh', 'ण': 'n', 'त': 't', 'थ': 'th', 'द': 'd', 'ध': 'dh', 'न': 'n',
  'प': 'p', 'फ': 'ph', 'ब': 'b', 'भ': 'bh', 'म': 'm', 'य': 'y', 'र': 'r', 'ल': 'l', 'ळ': 'l', 'व': 'v',
  'श': 'sh', 'ष': 'sh', 'स': 's', 'ह': 'h',
};
const _withDot = {'क': 'q', 'ख': 'kh', 'ग': 'g', 'ज': 'z', 'ड': 'd', 'ढ': 'dh', 'फ': 'f'};
/// U+0958–U+095F, letters with a dot below as one character → the letter whose dot is written separately.
const _dotted = 'कखगजडढफय';
final _dottedLetter = RegExp('[\u0958-\u095F]');
const _vowels = {
  'अ': 'a', 'आ': 'ā', 'इ': 'i', 'ई': 'ī', 'उ': 'u', 'ऊ': 'ū', 'ऋ': 'ri', 'ए': 'e', 'ऐ': 'ai', 'ओ': 'o', 'औ': 'au',
  'ऑ': 'o', 'ऍ': 'e',
};
const _signs = {
  'ा': 'ā', 'ि': 'i', 'ी': 'ī', 'ु': 'u', 'ू': 'ū', 'ृ': 'ri', 'े': 'e', 'ै': 'ai', 'ो': 'o', 'ौ': 'au', 'ॉ': 'o', 'ॅ': 'e',
};
const _virama = '\u094D', _dotBelow = '\u093C', _anusvara = '\u0902', _chandrabindu = '\u0901', _visarga = '\u0903';

bool hasDevanagari(String text) => _devanagari.hasMatch(text);

/// [text] with every Devanagari word in English letters; everything else (Latin, spaces, digits) stays.
String romanize(String text) => text
    .replaceAllMapped(_dottedLetter, (m) => '${_dotted[m[0]!.codeUnitAt(0) - 0x0958]}$_dotBelow')
    .replaceAllMapped(_devanagariWord, (m) => _usual[m[0]] ?? englishSpelling(m[0]!) ?? _word(m[0]!))
    .replaceAll(RegExp('[।॥]'), '.')
    .replaceAllMapped(RegExp('[०-९]'), (m) => '${m[0]!.codeUnitAt(0) - 0x0966}');

/// One consonant and/or vowel. [vowel] is '' for a consonant with no vowel (a virama, or a dropped "a").
class _Unit {
  _Unit(this.consonant, this.vowel, {this.unwritten = false});

  final String consonant;
  String vowel;
  bool unwritten; // the "a" that is spoken but not written
  bool nasal = false;
  String after = '';
}

String _word(String word) {
  final units = <_Unit>[];
  final chars = word
      .replaceAll('ज\u094Dञ', 'ग\u094Dय') // ज्ञ is spoken "gy"
      .split('');
  for (var i = 0; i < chars.length; i++) {
    final c = chars[i];
    var consonant = _consonants[c];
    if (consonant != null) {
      if (i + 1 < chars.length && chars[i + 1] == _dotBelow) {
        consonant = _withDot[c] ?? consonant;
        i++;
      }
      final next = i + 1 < chars.length ? chars[i + 1] : '';
      if (next == _virama) {
        units.add(_Unit(consonant, ''));
        i++;
      } else if (_signs[next] case final sign?) {
        units.add(_Unit(consonant, sign));
        i++;
      } else {
        units.add(_Unit(consonant, 'a', unwritten: true));
      }
    } else if (_vowels[c] case final vowel?) {
      units.add(_Unit('', vowel));
    } else if (units.isNotEmpty && (c == _anusvara || c == _chandrabindu)) {
      units.last.nasal = true;
    } else if (units.isNotEmpty && c == _visarga) {
      units.last.after = 'h';
    }
  }
  _dropSilentA(units);

  final out = StringBuffer();
  for (var i = 0; i < units.length; i++) {
    final u = units[i];
    out.write(u.consonant);
    out.write(_spelling(units, i));
    if (u.nasal) {
      final next = i + 1 < units.length ? units[i + 1].consonant : '';
      out.write(next.startsWith(RegExp('[pbm]')) ? 'm' : 'n');
    }
    out.write(u.after);
  }
  return out.toString();
}

/// ā ī ū → aa ee oo inside a word, a i u at its end or before another vowel; लिए → liye, गए → gaye.
String _spelling(List<_Unit> units, int i) {
  final vowel = units[i].vowel;
  final last = i == units.length - 1;
  final beforeVowel = !last && units[i + 1].consonant.isEmpty;
  if (beforeVowel && units[i + 1].vowel == 'e' && const {'a', 'ā', 'i', 'ī'}.contains(vowel)) {
    return '${vowel == 'ā' ? 'aa' : vowel == 'ī' ? 'i' : vowel}y';
  }
  final beforeY = !last && units[i + 1].consonant == 'y'; // भारतीय → bhaartiya
  final onlyNasal = units.length == 1 && units[i].nasal; // हाँ → haan, हूँ → hoon
  final short = beforeVowel || (last && units[i].consonant.isNotEmpty && !onlyNasal) || (last && i > 0);
  return switch (vowel) {
    'ā' => short ? 'a' : 'aa',
    'ī' => short || beforeY ? 'i' : 'ee',
    'ū' => short ? 'u' : 'oo',
    _ => vowel,
  };
}

void _dropSilentA(List<_Unit> units) {
  bool droppable(_Unit u) => u.unwritten && !u.nasal && u.after.isEmpty;
  bool afterCluster(int i) => i > 0 && units[i - 1].vowel.isEmpty;

  final last = units.length - 1;
  if (last > 0 && droppable(units[last])) {
    final u = units[last];
    final keep = (afterCluster(last) && const {'y', 'r', 'l', 'v'}.contains(u.consonant)) || // मित्र, राज्य
        (u.consonant == 'y' && const {'i', 'ī'}.contains(units[last - 1].vowel)); // भारतीय
    if (!keep) u.vowel = '';
  }
  // From the end: vowel, consonant + "a", consonant + vowel.
  for (var i = last - 1; i > 0; i--) {
    final next = units[i + 1];
    if (droppable(units[i]) && !afterCluster(i) && next.consonant.isNotEmpty && next.vowel.isNotEmpty) {
      units[i].vowel = '';
    }
  }
}
