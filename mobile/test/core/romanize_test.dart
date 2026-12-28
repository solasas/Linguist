import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/romanize.dart';

void main() {
  const words = {
    // the unwritten "a"
    'किसान': 'kisaan', 'सरकार': 'sarkaar', 'सरकारी': 'sarkaari', 'नमक': 'namak', 'नमकीन': 'namkeen', 'जनता': 'janta',
    'योजना': 'yojna', 'समझना': 'samajhna', 'राजनीति': 'raajneeti', 'बुधवार': 'budhvaar', 'अदालत': 'adaalat',
    'भारत': 'Bharat', 'लगभग': 'lagbhag', 'बचपन': 'bachpan', 'शहर': 'shehar', 'न': 'na', 'गई': 'gayi', 'कई': 'kai',
    // clusters keep it
    'मित्र': 'mitra', 'राज्य': 'raajya', 'भारतीय': 'bhaartiya', 'धर्म': 'dharm', 'प्रधानमंत्री': 'pradhaanmantri',
    'नमस्ते': 'namaste', 'क्या': 'kya', 'स्कूल': 'school',
    // nasal vowels
    'हैं': 'hain', 'में': 'mein', 'मुंबई': 'Mumbai', 'हिंदी': 'hindi', 'हिन्दी': 'hindi', 'किसानों': 'kisaanon',
    'पाँच': 'paanch', 'नवंबर': 'navambar',
    'हाँ': 'haan', 'हूँ': 'hoon', 'नहीं': 'nahin', 'नेताओं': 'netaon',
    // vowels next to each other
    'लिए': 'liye', 'गए': 'gaye', 'जाए': 'jaaye', 'हुआ': 'hua', 'कोई': 'koi',
    // everyday spellings the rules don't give
    'यह': 'yeh', 'वह': 'woh', 'पहले': 'pehle',
    // dotted letters
    'पढ़ना': 'padhna', 'लड़की': 'ladki', 'ज़रूरत': 'zaroorat', 'फ़ैसला': 'faisla', 'डॉक्टर': 'doctor',
    'ज्ञान': 'gyaan', 'दुःख': 'duhkh',
  };
  for (final e in words.entries) {
    test('${e.key} is ${e.value}', () => expect(romanize(e.key), e.value));
  }

  test('English words, initials and names get their usual spelling', () {
    expect(romanize('यूपी में टीचर भर्ती के कैंडिडेट्स'), 'UP mein teacher bharti ke candidates');
    expect(romanize('सीएम योगी बाराबंकी पहुंचे'), 'CM Yogi Barabanki pahunche');
    expect(romanize('बीबीसी न्यूज़, एफआईआर, डब्ल्यूएचओ'), 'BBC news, FIR, WHO');
    expect(romanize('न्यू\u095B'), isNotEmpty);
    expect(romanize('न्यूज\u093C'), romanize('न्यू\u095B')); // both ways of writing the dot
  });

  test('Hindi words that look like letters or names stay Hindi', () {
    expect(romanize('वह आई'), 'woh aayi');
    expect(romanize('बीवी के साथ'), 'beevi ke saath');
    expect(romanize('कमल का फूल'), 'kamal ka phool');
  });

  test('letters with a dot below read the same as one or two characters', () {
    expect(romanize('\u095D'), romanize('\u0922\u093C'));
    expect(romanize('ल\u095Cकी'), 'ladki');
  });

  test('a sentence keeps its spaces, digits, Latin words and punctuation', () {
    expect(romanize('सरकार ने 25 नई योजनाएं शुरू कीं, CM ने कहा।'), 'sarkaar ne 25 nayi yojnaayen shuru keen, CM ne kaha.');
    expect(romanize('२०२६'), '2026');
  });

  test('other languages are untouched', () {
    expect(hasDevanagari('Die Bahn erhöht die Preise.'), isFalse);
    expect(romanize('Die Bahn erhöht die Preise.'), 'Die Bahn erhöht die Preise.');
    expect(hasDevanagari('किसान'), isTrue);
  });
}
