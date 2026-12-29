import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/labels.dart';

void main() {
  test('German nouns get der, die or das', () {
    expect(articleFor('de', 'Land', 'neuter'), 'das');
    expect(articleFor('de', 'Militärpräsenz', 'feminine', partOfSpeech: 'noun'), 'die');
  });

  test("French nouns get le or la, and un or une where l' would hide the gender", () {
    expect(articleFor('fr', 'capacité', 'feminine'), 'la');
    expect(articleFor('fr', 'ordinateur', 'masculine'), 'un');
    expect(articleFor('fr', 'École', 'feminine'), 'une');
    expect(articleFor('fr', 'hôpital', 'masculine'), 'un');
  });

  test('no article without a gender, for other words, or in Hindi', () {
    expect(articleFor('de', 'Smartphone', null), isNull);
    expect(articleFor('de', 'laufen', 'neuter', partOfSpeech: 'verb'), isNull);
    expect(articleFor('hi', 'कमल', 'masculine'), isNull);
  });
}
