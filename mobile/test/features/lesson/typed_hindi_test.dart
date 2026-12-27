import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/features/lesson/typed_hindi.dart';

void main() {
  const sentences = ['सरकार ने किसानों की मदद की।', 'उसने कहा कि वापसी नहीं होगी।'];
  String typed(String answer, String gap) => typedHindi(answer, sentenceWithBlank: gap, sentences: sentences);

  test('English letters become the word from the story, however they are spelled', () {
    for (final answer in ['kisaanon', 'kisanon', ' Kisano ']) {
      expect(typed(answer, 'सरकार ने ___ की मदद की।'), 'किसानों');
    }
    expect(typed('wapsi', 'उसने कहा कि ___ नहीं होगी।'), 'वापसी');
    expect(typed('nahi', 'उसने कहा कि वापसी ___ होगी।'), 'नहीं');
  });

  test('of two words that sound alike, the one that fits the gap is meant', () {
    expect(typed('ki', 'उसने कहा ___ वापसी नहीं होगी।'), 'कि');
    expect(typed('ki', 'सरकार ने किसानों ___ मदद की।'), 'की');
  });

  test('a wrong word stays wrong', () {
    expect(typed('sarkaar', 'सरकार ने ___ की मदद की।'), 'सरकार');
    expect(typed('paani', 'सरकार ने ___ की मदद की।'), 'paani');
    expect(typed('', 'सरकार ने ___ की मदद की।'), '');
  });

  test('Hindi script and other languages are sent as typed', () {
    expect(typed('किसान', 'सरकार ने ___ की मदद की।'), 'किसान');
    expect(typedHindi(' Kunden ', sentenceWithBlank: 'Viele ___ sind da.', sentences: const ['Viele Kunden sind da.']), 'Kunden');
  });
}
