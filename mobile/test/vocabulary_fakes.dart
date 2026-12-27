import 'package:linguist/api/export.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/vocabulary/vocab_word.dart';
import 'package:linguist/features/vocabulary/vocabulary_repository.dart';

VocabWord savedWord(int id, String lemma, {String? surfaceForm, String? sentence, bool due = true, String? meaning}) =>
    VocabWord(
      id: id,
      lemma: lemma.toLowerCase(),
      surfaceForm: surfaceForm ?? lemma,
      language: 'de',
      partOfSpeech: 'NOUN',
      sentence: sentence,
      due: due,
      meaning: meaning == null
          ? null
          : WordMeaning(
              lemma: lemma,
              partOfSpeech: 'noun',
              gender: 'masculine',
              meaningInContext: meaning,
              otherMeanings: const [],
              example: Example(sentence: 'Beispiel mit $lemma.', translation: 'Example with $meaning.'),
              cefrLevel: 'A2',
            ),
    );

final testWords = [
  savedWord(1, 'Preis', surfaceForm: 'Preise', sentence: 'Die Bahn erhöht die Preise.', meaning: 'price'),
  savedWord(2, 'Kunde', surfaceForm: 'Kunden', sentence: 'Viele Kunden sind verärgert.', meaning: 'customer'),
  savedWord(3, 'Ticket', sentence: 'Das Ticket wird teurer.', due: false, meaning: 'ticket'),
];

class FakeVocabularyRepository implements VocabularyRepository {
  FakeVocabularyRepository({List<VocabWord>? words}) : words = words ?? testWords;

  List<VocabWord> words;
  final reviews = <(int, int)>[]; // (word id, grade)
  int listCalls = 0;
  String? lastLanguage;
  bool failList = false;
  bool failNextReview = false;

  @override
  Future<VocabList> list({bool dueOnly = false, String? language}) async {
    listCalls++;
    lastLanguage = language;
    if (failList) {
      failList = false;
      throw ApiException(status: 503, title: 'Unavailable', detail: 'Backend is down');
    }
    final selected = dueOnly ? words.where((w) => w.due).toList() : words;
    return VocabList(words: selected, dueCount: words.where((w) => w.due).length);
  }

  @override
  Future<void> review(int id, ReviewGrade grade) async {
    if (failNextReview) {
      failNextReview = false;
      throw ApiException(status: 500, title: 'Error');
    }
    reviews.add((id, grade.grade));
  }
}
