import '../../api/export.dart';
import '../../core/romanize.dart';

/// A saved word for the vocabulary list and flashcards. Built from the generated [VocabularyWord].
class VocabWord {
  const VocabWord({
    required this.id,
    required this.lemma,
    required this.surfaceForm,
    required this.language,
    required this.partOfSpeech,
    required this.due,
    this.sentence,
    this.meaning,
    this.meaningText,
    this.dueAt,
    this.intervalDays = 0,
    this.sourceTitle,
    this.savedAt,
    this.nextReviewDays = const {},
  });

  final int id;
  final String lemma;
  final String surfaceForm; // as written in the source sentence
  final String language;
  final String partOfSpeech;
  final String? sentence;
  final WordMeaning? meaning; // the meaning the reader showed when it was saved
  final String? meaningText; // short meaning of a word saved from a lesson card
  final bool due;
  final DateTime? dueAt;
  final int intervalDays; // SM-2 interval; >= 21 days counts as mastered
  final String? sourceTitle; // article the word was saved from
  final DateTime? savedAt;
  final Map<ReviewGrade, int> nextReviewDays; // days until the word comes back for each button

  bool get mastered => intervalDays >= 21;

  /// The word shown on cards: the dictionary form the reader showed, else the pipeline's lemma.
  String get headword => meaning?.lemma ?? lemma;

  String? get shortMeaning => meaning?.meaningInContext ?? meaningText;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [headword, surfaceForm, romanize(headword), shortMeaning ?? '']
        .any((field) => field.toLowerCase().contains(q));
  }

  static VocabWord? fromApi(VocabularyWord w) {
    final id = w.id;
    final lemma = w.lemma;
    if (id == null || lemma == null) return null;
    return VocabWord(
      id: id,
      lemma: lemma,
      surfaceForm: w.surfaceForm ?? lemma,
      language: w.language ?? '',
      partOfSpeech: w.partOfSpeech ?? '',
      sentence: w.sentence,
      meaning: w.meaning,
      meaningText: w.meaningText,
      due: w.due ?? false,
      dueAt: w.dueAt,
      intervalDays: w.intervalDays ?? 0,
      sourceTitle: w.sourceTitle,
      savedAt: w.savedAt,
      nextReviewDays: {
        if (w.nextReview?.againDays != null) ReviewGrade.again: w.nextReview!.againDays!,
        if (w.nextReview?.hardDays != null) ReviewGrade.hard: w.nextReview!.hardDays!,
        if (w.nextReview?.goodDays != null) ReviewGrade.good: w.nextReview!.goodDays!,
        if (w.nextReview?.easyDays != null) ReviewGrade.easy: w.nextReview!.easyDays!,
      },
    );
  }
}

class VocabList {
  const VocabList({required this.words, required this.dueCount});

  final List<VocabWord> words;
  final int dueCount;
}

/// Flashcard buttons and the SM-2 grades they send.
enum ReviewGrade {
  again('Forgot', 1),
  hard('Hard', 3),
  good('Good', 4),
  easy('Easy', 5);

  const ReviewGrade(this.label, this.grade);

  final String label;
  final int grade;
}
