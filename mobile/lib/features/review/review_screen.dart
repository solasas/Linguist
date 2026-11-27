import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors.dart';
import '../../core/session_tracker.dart';
import '../../design/design.dart';
import 'review_controller.dart';
import 'widgets/flashcard.dart';
import 'widgets/grade_buttons.dart';
import 'widgets/review_summary.dart';

/// Flashcard review of the words due now, on ink.
class ReviewScreen extends ConsumerWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final review = ref.watch(reviewControllerProvider);
    final controller = ref.read(reviewControllerProvider.notifier);
    final state = review.value;
    String two(int n) => n.toString().padLeft(2, '0');
    final counter = state == null || state.finished
        ? 'REVIEW'
        : 'CARD ${two(state.index + 1)} / ${two(state.cards.length)}';
    return SessionScope(
      kind: SessionKind.review,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light, // light status bar on ink
        child: Scaffold(
          backgroundColor: Palette.ink,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 56,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        left: 6,
                        child: IconButton(
                          tooltip: 'Close review',
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.close, color: Palette.onInk, size: 28),
                        ),
                      ),
                      Text(
                        counter,
                        semanticsLabel: state == null || state.finished
                            ? 'Review'
                            : 'Card ${state.index + 1} of ${state.cards.length}',
                        style: Typo.kicker.copyWith(color: Palette.onInk, fontSize: 13, letterSpacing: 2.6),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: switch (review) {
                    AsyncError(:final error) when !review.isLoading => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              friendlyMessage(error, fallback: 'Could not load the words to review.'),
                              key: const Key('error-message'),
                              textAlign: TextAlign.center,
                              style: Typo.body.copyWith(color: Palette.onInk, fontSize: 16),
                            ),
                            const SizedBox(height: 16),
                            OnInkOutlineButton(
                              label: 'Retry',
                              onPressed: () => ref.invalidate(reviewControllerProvider),
                            ),
                          ],
                        ),
                      ),
                    ),
                    AsyncData(:final value) when value.finished => ReviewSummary(
                      grades: value.grades,
                      onDone: () => context.pop(),
                    ),
                    AsyncData(:final value) => Padding(
                      padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                              child: Flashcard(
                                key: ValueKey('card-${value.current!.id}'),
                                word: value.current!,
                                flipped: value.flipped,
                                stacked: value.index < value.cards.length - 1,
                                onTap: controller.flip,
                              ),
                            ),
                          ),
                          if (value.error != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                value.error!,
                                textAlign: TextAlign.center,
                                style: Typo.body.copyWith(color: Palette.coralOnInk),
                              ),
                            ),
                          const SizedBox(height: 24),
                          if (value.flipped)
                            GradeButtons(enabled: !value.submitting, onGrade: controller.grade)
                          else
                            HighlighterButton(
                              key: const Key('show-answer'),
                              label: 'Show meaning',
                              height: 60,
                              onPressed: controller.flip,
                            ),
                        ],
                      ),
                    ),
                    _ => const Center(child: CircularProgressIndicator(color: Palette.highlightB, strokeWidth: 2)),
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
