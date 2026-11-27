import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import 'review_controller.dart';
import 'widgets/flashcard.dart';
import 'widgets/grade_buttons.dart';
import 'widgets/review_summary.dart';

/// Flashcard review of the words due now.
class ReviewScreen extends ConsumerWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final review = ref.watch(reviewControllerProvider);
    final controller = ref.read(reviewControllerProvider.notifier);
    final state = review.value;
    return SessionScope(
      kind: SessionKind.review,
      child: Scaffold(
        appBar: AppBar(
          title: Text(state == null || state.finished ? 'Review' : 'Card ${state.index + 1} of ${state.cards.length}'),
          bottom: state == null || state.cards.isEmpty
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(4),
                  child: LinearProgressIndicator(value: state.index / state.cards.length),
                ),
        ),
        body: switch (review) {
          AsyncError(:final error) when !review.isLoading => ErrorView(
            error: error,
            fallback: 'Could not load the words to review.',
            onRetry: () => ref.invalidate(reviewControllerProvider),
          ),
          AsyncData(:final value) when value.finished => ReviewSummary(
            grades: value.grades,
            onDone: () => context.pop(),
          ),
          AsyncData(:final value) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Flashcard(
                      key: ValueKey('card-${value.current!.id}'),
                      word: value.current!,
                      flipped: value.flipped,
                      onTap: controller.flip,
                    ),
                  ),
                  if (value.error != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        value.error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (value.flipped)
                    GradeButtons(enabled: !value.submitting, onGrade: controller.grade)
                  else
                    OutlinedButton(
                      key: const Key('show-answer'),
                      onPressed: controller.flip,
                      child: const Text('Show meaning'),
                    ),
                ],
              ),
            ),
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}
