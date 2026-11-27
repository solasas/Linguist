import 'package:linguist/api/export.dart';
import 'package:linguist/core/api_client.dart';
import 'package:linguist/features/lesson/lesson_data.dart';
import 'package:linguist/features/lesson/lesson_repository.dart';

const testLesson = LessonData(
  id: 5,
  articleId: 1,
  vocabulary: [
    VocabItem(lemma: 'erhöhen', meaning: 'to raise', sentenceFromArticle: 'Die Bahn erhöht die Preise.'),
    VocabItem(lemma: 'Kunde', meaning: 'customer', sentenceFromArticle: 'Viele Kunden sind verärgert.'),
  ],
  grammar: GrammarNote(pattern: 'Verb second', explanation: 'The verb comes second.', exampleFromSentence: 'Die Bahn erhöht'),
  questions: [
    LessonQuestion(index: 0, question: 'Was erhöht die Bahn?', options: ['Die Preise', 'Die Löhne', 'Die Steuern', 'Die Mieten']),
    LessonQuestion(index: 1, question: 'Wer ist verärgert?', options: ['Die Bahn', 'Die Kunden', 'Die Regierung', 'Niemand']),
  ],
  blanks: [LessonBlank(index: 0, sentenceWithBlank: 'Viele ___ sind verärgert.', hint: 'people who buy tickets')],
);

/// Correct answers: question 0 → 0, question 1 → 1, blank 0 → "Kunden".
class FakeLessonRepository implements LessonRepository {
  final calls = <String>[];
  List<int>? submittedQuestions;
  List<String>? submittedBlanks;
  bool failStart = false;
  bool failNextCheck = false;
  int? saveStatus;

  static const correct = {0: 0, 1: 1};

  @override
  Future<LessonData> start(int articleId) async {
    calls.add('start $articleId');
    if (failStart) {
      failStart = false;
      throw ApiException(status: 502, title: 'AI service error', detail: 'The AI service returned an invalid result.');
    }
    return testLesson;
  }

  @override
  Future<QuestionCheck> check(int lessonId, int questionIndex, int chosenIndex) async {
    calls.add('check $questionIndex $chosenIndex');
    if (failNextCheck) {
      failNextCheck = false;
      throw ApiException(status: 500, title: 'Error', detail: 'Server error');
    }
    final right = correct[questionIndex]!;
    return QuestionCheck(index: questionIndex, chosenIndex: chosenIndex, correct: chosenIndex == right,
        correctIndex: right, explanation: 'Because of sentence ${questionIndex + 1}.');
  }

  @override
  Future<void> saveWord(int lessonId, int index) async {
    calls.add('save $index');
    final status = saveStatus;
    if (status != null) throw ApiException(status: status, title: 'Error', detail: 'Cannot save this word');
  }

  @override
  Future<AttemptResult> submit(int lessonId, {required List<int> questions, required List<String> blanks}) async {
    calls.add('submit');
    submittedQuestions = questions;
    submittedBlanks = blanks;
    final q = [
      for (var i = 0; i < questions.length; i++)
        QuestionResult(index: i, chosenIndex: questions[i], correctIndex: correct[i], correct: questions[i] == correct[i],
            explanation: 'Because of sentence ${i + 1}.'),
    ];
    // like the server: case and surrounding spaces are ignored
    final b = [FillBlankResult(index: 0, given: blanks[0], answer: 'Kunden', correct: blanks[0].toLowerCase() == 'kunden')];
    final right = q.where((r) => r.correct!).length + b.where((r) => r.correct!).length;
    return AttemptResult(lessonId: lessonId, score: right / 3, correct: right, total: 3, questions: q, fillInBlank: b);
  }
}
