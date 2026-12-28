import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/snack.dart';
import '../../design/design.dart';
import '../reader/reader_settings.dart';
import '../reader/speech.dart';
import 'review_controller.dart';
import 'widgets/flashcard.dart';
import 'widgets/grade_buttons.dart';
import 'widgets/review_summary.dart';

/// Practise the words due now, one index card at a time.
class ReviewScreen extends ConsumerWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final review = ref.watch(reviewControllerProvider);
    final controller = ref.read(reviewControllerProvider.notifier);
    final state = review.value;
    final label = state == null || state.finished ? 'Practise' : 'Practise · ${state.index + 1} of ${state.cards.length}';
    return SessionScope(
      kind: SessionKind.review,
      child: Scaffold(
        body: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 8),
              child: Row(children: [
                SquareIconButton(icon: Icons.arrow_back, align: Alignment.centerLeft, tooltip: 'Back', onPressed: () => context.pop()),
                Expanded(
                  child: Text(label, key: const Key('review-counter'), textAlign: TextAlign.center,
                      semanticsLabel: state == null || state.finished ? 'Practise' : 'Card ${state.index + 1} of ${state.cards.length}',
                      style: Typo.label),
                ),
                const SizedBox(width: Space.minTouch),
              ]),
            ),
            Expanded(
              child: switch (review) {
                AsyncError(:final error) when !review.isLoading => ErrorView(
                    error: error,
                    fallback: 'Could not load the words to practise.',
                    onRetry: () => ref.invalidate(reviewControllerProvider),
                  ),
                AsyncData(:final value) when value.finished => ReviewSummary(grades: value.grades, onDone: () => context.pop()),
                AsyncData(:final value) => Padding(
                    padding: const EdgeInsets.fromLTRB(Space.screen, 16, Space.screen, 16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Expanded(
                        child: Flashcard(
                          key: ValueKey('card-${value.current!.id}'),
                          word: value.current!,
                          flipped: value.flipped,
                          onTap: controller.flip,
                          onListen: () => ref
                              .read(speechProvider)
                              .speak(value.current!.headword,
                                  language: value.current!.language, speed: ref.read(readerSettingsProvider).speed)
                              .catchError((Object e) {
                            if (context.mounted) showErrorSnack(context, e, fallback: "Read-aloud isn't available on this device.");
                          }),
                        ),
                      ),
                      if (value.error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(value.error!, textAlign: TextAlign.center, style: Typo.body(14, color: Signal.error)),
                        ),
                      const SizedBox(height: 22),
                      if (value.flipped)
                        GradeButtons(
                          enabled: !value.submitting,
                          onGrade: controller.grade,
                          nextDays: value.current!.nextReviewDays,
                        )
                      else
                        KeyedSubtree(
                          key: const Key('show-answer'),
                          child: PrimaryButton(label: 'Show what it means', onPressed: controller.flip),
                        ),
                    ]),
                  ),
                _ => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              },
            ),
          ]),
        ),
      ),
    );
  }
}
