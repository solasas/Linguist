import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/romanize.dart';

void main() {
  const words = {
    // the unwritten "a"
    'किसान': 'kisān', 'सरकार': 'sarkār', 'सरकारी': 'sarkārī', 'नमक': 'namak', 'नमकीन': 'namkīn', 'जनता': 'jantā',
    'योजना': 'yojnā', 'समझना': 'samajhnā', 'राजनीति': 'rājnīti', 'बुधवार': 'budhvār', 'अदालत': 'adālat',
    'भारत': 'bhārat', 'लगभग': 'lagbhag', 'बचपन': 'bachpan', 'शहर': 'shahar', 'न': 'na', 'गई': 'gaī', 'कई': 'kaī',
    // clusters keep it
    'मित्र': 'mitra', 'राज्य': 'rājya', 'भारतीय': 'bhārtīya', 'धर्म': 'dharm', 'प्रधानमंत्री': 'pradhānmantrī',
    'नमस्ते': 'namaste', 'क्या': 'kyā', 'स्कूल': 'skūl',
    // nasal vowels
    'हैं': 'hain', 'में': 'men', 'मुंबई': 'mumbaī', 'हिंदी': 'hindī', 'हिन्दी': 'hindī', 'किसानों': 'kisānon',
    'पाँच': 'pānch', 'नवंबर': 'navambar',
    // dotted letters
    'पढ़ना': 'paṛhnā', 'लड़की': 'laṛkī', 'ज़रूरत': 'zarūrat', 'फ़ैसला': 'faislā', 'डॉक्टर': 'ḍokṭar',
    'ज्ञान': 'gyān', 'दुःख': 'duhkh',
  };
  for (final e in words.entries) {
    test('${e.key} is ${e.value}', () => expect(romanize(e.key), e.value));
  }

  test('letters with a dot below read the same as one or two characters', () {
    expect(romanize('\u095D'), romanize('\u0922\u093C'));
    expect(romanize('ल\u095Cकी'), 'laṛkī');
  });

  test('a sentence keeps its spaces, digits, Latin words and punctuation', () {
    expect(romanize('सरकार ने 25 नई योजनाएं शुरू कीं, CM ने कहा।'), 'sarkār ne 25 naī yojnāen shurū kīn, CM ne kahā.');
    expect(romanize('२०२६'), '2026');
  });

  test('other languages are untouched', () {
    expect(hasDevanagari('Die Bahn erhöht die Preise.'), isFalse);
    expect(romanize('Die Bahn erhöht die Preise.'), 'Die Bahn erhöht die Preise.');
    expect(hasDevanagari('किसान'), isTrue);
  });
}
