import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import '../../core/errors.dart';
import '../../core/romanize.dart';
import '../reader/reader_providers.dart';
import '../vocabulary/vocabulary_repository.dart';
import 'lesson_data.dart';
import 'lesson_repository.dart';
import 'typed_hindi.dart';

/// One run through a lesson: current step, answers, feedback, saved words and the final result.
class LessonSession {
  const LessonSession({
    required this.lesson,
    required this.steps,
    this.step = 0,
    this.checks = const {},
    this.checking,
    this.checkError,
    this.blanks = const {},
    this.saved = const {},
    this.saveErrors = const {},
    this.submitting = false,
    this.submitError,
    this.result,
  });

  final LessonData lesson;
  final List<LessonStep> steps;
  final int step;
  final Map<int, QuestionCheck> checks; // question index → feedback
  final int? checking; // question being checked
  final String? checkError;
  final Map<int, String> blanks; // blank index → typed text
  final Set<int> saved; // vocabulary card indexes
  final Map<int, String> saveErrors;
  final bool submitting;
  final String? submitError;
  final AttemptResult? result;

  LessonStep get current => steps[step];
  bool get isLast => step == steps.length - 1;
  double get progress => steps.isEmpty ? 1 : (step + 1) / steps.length;

  /// Questions must be answered before moving on; everything else can be skipped.
  bool get canContinue => switch (current) {
    QuestionStep(:final index) => checks.containsKey(index),
    _ => true,
  };

  LessonSession copyWith({
    int? step,
    Map<int, QuestionCheck>? checks,
    int? Function()? checking,
    String? Function()? checkError,
    Map<int, String>? blanks,
    Set<int>? saved,
    Map<int, String>? saveErrors,
    bool? submitting,
    String? Function()? submitError,
    AttemptResult? result,
  }) => LessonSession(
    lesson: lesson,
    steps: steps,
    step: step ?? this.step,
    checks: checks ?? this.checks,
    checking: checking != null ? checking() : this.checking,
    checkError: checkError != null ? checkError() : this.checkError,
    blanks: blanks ?? this.blanks,
    saved: saved ?? this.saved,
    saveErrors: saveErrors ?? this.saveErrors,
    submitting: submitting ?? this.submitting,
    submitError: submitError != null ? submitError() : this.submitError,
    result: result ?? this.result,
  );
}

class LessonController extends AsyncNotifier<LessonSession> {
  LessonController(this.articleId);

  final int articleId;

  LessonRepository get _repo => ref.read(lessonRepositoryProvider);

  @override
  Future<LessonSession> build() async {
    final lesson = await ref.read(lessonRepositoryProvider).start(articleId);
    return LessonSession(lesson: lesson, steps: lessonSteps(lesson));
  }

  LessonSession get _s => state.requireValue;

  void _set(LessonSession s) => state = AsyncData(s);

  void next() {
    if (_s.canContinue && !_s.isLast) _set(_s.copyWith(step: _s.step + 1, checkError: () => null));
  }

  void back() {
    if (_s.step > 0) _set(_s.copyWith(step: _s.step - 1, checkError: () => null));
  }

  /// Checks a multiple-choice answer on the server; the first answer counts.
  Future<void> answer(int questionIndex, int chosenIndex) async {
    if (_s.checks.containsKey(questionIndex) || _s.checking != null) return;
    _set(_s.copyWith(checking: () => questionIndex, checkError: () => null));
    try {
      final check = await _repo.check(_s.lesson.id, questionIndex, chosenIndex);
      _set(_s.copyWith(checks: {..._s.checks, questionIndex: check}, checking: () => null));
    } catch (e) {
      _set(
        _s.copyWith(
          checking: () => null,
          checkError: () => friendlyMessage(e, fallback: 'Could not check the answer. Try again.'),
        ),
      );
    }
  }

  void setBlank(int index, String text) => _set(_s.copyWith(blanks: {..._s.blanks, index: text}));

  Future<void> saveWord(int index) async {
    try {
      await _repo.saveWord(_s.lesson.id, index);
      _set(_s.copyWith(saved: {..._s.saved, index}, saveErrors: {..._s.saveErrors}..remove(index)));
      ref.invalidate(vocabularyProvider);
    } catch (e) {
      if (e is ApiException && e.status == 409) {
        _set(_s.copyWith(saved: {..._s.saved, index}));
      } else {
        _set(
          _s.copyWith(
            saveErrors: {
              ..._s.saveErrors,
              index: friendlyMessage(e, fallback: "The word couldn't be saved."),
            },
          ),
        );
      }
    }
  }

  /// The typed blanks, trimmed; Hindi typed in English letters is turned back into the story's word.
  Future<List<String>> _typedBlanks(LessonData lesson) async {
    var sentences = [for (final v in lesson.vocabulary) v.sentenceFromArticle];
    if (lesson.blanks.any((b) => hasDevanagari(b.sentenceWithBlank))) {
      try {
        final article = await ref.read(articleProvider(lesson.articleId).future);
        sentences = [for (final s in article.sentences) s.text, ...sentences];
      } catch (_) {
        // The lesson's own sentences still help.
      }
    }
    return [
      for (final b in lesson.blanks)
        typedHindi(_s.blanks[b.index] ?? '', sentenceWithBlank: b.sentenceWithBlank, sentences: sentences),
    ];
  }

  /// Sends every answer; blanks are trimmed (the server also ignores case and punctuation).
  Future<void> submit() async {
    final lesson = _s.lesson;
    _set(_s.copyWith(submitting: true, submitError: () => null));
    try {
      final result = await _repo.submit(
        lesson.id,
        questions: [for (final q in lesson.questions) _s.checks[q.index]?.chosenIndex ?? -1],
        blanks: await _typedBlanks(lesson),
      );
      _set(_s.copyWith(submitting: false, result: result));
    } catch (e) {
      _set(
        _s.copyWith(
          submitting: false,
          submitError: () => friendlyMessage(e, fallback: 'Could not submit your answers. Try again.'),
        ),
      );
    }
  }
}

Duration? _noRetry(int retryCount, Object error) => null;

final lessonControllerProvider = AsyncNotifierProvider.autoDispose.family<LessonController, LessonSession, int>(
  LessonController.new,
  retry: _noRetry,
);
