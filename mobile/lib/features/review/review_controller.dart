import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../onboarding/profile_repository.dart';
import '../vocabulary/vocab_word.dart';
import '../vocabulary/vocabulary_repository.dart';

/// One review session over the words due when it started.
class ReviewState {
  const ReviewState({
    required this.cards,
    this.index = 0,
    this.flipped = false,
    this.submitting = false,
    this.error,
    this.grades = const {},
  });

  final List<VocabWord> cards;
  final int index;
  final bool flipped;
  final bool submitting;
  final String? error; // last review request failed; the card stays
  final Map<ReviewGrade, int> grades; // how often each button was used

  bool get finished => index >= cards.length;
  VocabWord? get current => finished ? null : cards[index];
  int get reviewed => grades.values.fold(0, (a, b) => a + b);

  ReviewState copyWith({int? index, bool? flipped, bool? submitting, String? error, Map<ReviewGrade, int>? grades}) =>
      ReviewState(
        cards: cards,
        index: index ?? this.index,
        flipped: flipped ?? this.flipped,
        submitting: submitting ?? this.submitting,
        error: error,
        grades: grades ?? this.grades,
      );
}

class ReviewController extends AsyncNotifier<ReviewState> {
  @override
  Future<ReviewState> build() async {
    final language = await ref.watch(currentLanguageProvider.future);
    final due = await ref.read(vocabularyRepositoryProvider).list(dueOnly: true, language: language);
    return ReviewState(cards: due.words);
  }

  void flip() {
    final s = state.value;
    if (s == null || s.finished) return;
    state = AsyncData(s.copyWith(flipped: !s.flipped, error: s.error));
  }

  /// Sends the grade; on success moves to the next card, on failure keeps the card and shows the error.
  Future<void> grade(ReviewGrade grade) async {
    final s = state.value;
    final card = s?.current;
    if (s == null || card == null || s.submitting) return;
    state = AsyncData(s.copyWith(submitting: true));
    try {
      await ref.read(vocabularyRepositoryProvider).review(card.id, grade);
      final grades = {...s.grades, grade: (s.grades[grade] ?? 0) + 1};
      state = AsyncData(s.copyWith(index: s.index + 1, flipped: false, grades: grades));
      if (state.value!.finished) ref.invalidate(vocabularyProvider);
    } catch (e) {
      state = AsyncData(s.copyWith(error: 'Could not save the review. Try again.'));
    }
  }
}

Duration? _noRetry(int retryCount, Object error) => null;

/// autoDispose: leaving the review screen ends the session; the next one loads the words due then.
final reviewControllerProvider =
    AsyncNotifierProvider.autoDispose<ReviewController, ReviewState>(ReviewController.new, retry: _noRetry);
