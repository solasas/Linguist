import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/skeleton.dart';
import '../../design/design.dart';
import 'lesson_controller.dart';
import 'lesson_data.dart';
import 'widgets/blank_step.dart';
import 'widgets/grammar_step.dart';
import 'widgets/lesson_nav_bar.dart';
import 'widgets/lesson_result_view.dart';
import 'widgets/question_step.dart';
import 'widgets/vocab_card_step.dart';

/// The story's lesson: close, progress segments and "n/total", the steps, then the graded result.
class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = lessonControllerProvider(articleId);
    final session = ref.watch(provider);
    final value = session.value;
    final inProgress = value != null && value.result == null && value.steps.isNotEmpty;
    return SessionScope(
      kind: SessionKind.lesson,
      child: Scaffold(
        body: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 12, Space.screen, 8),
              child: Row(children: [
                SquareIconButton(icon: Icons.close, align: Alignment.centerLeft, tooltip: 'Close lesson', onPressed: () => context.pop()),
                const SizedBox(width: 16),
                Expanded(
                  child: inProgress
                      ? KeyedSubtree(
                          key: const Key('lesson-progress'),
                          child: SegmentBar(total: value.steps.length, done: value.step + 1),
                        )
                      : const SizedBox.shrink(),
                ),
                if (inProgress) ...[
                  const SizedBox(width: 14),
                  Text('${value.step + 1}/${value.steps.length}', key: const Key('lesson-step'),
                      semanticsLabel: 'Step ${value.step + 1} of ${value.steps.length}', style: Typo.display(20)),
                ],
              ]),
            ),
            Expanded(
              child: switch (session) {
                AsyncError(:final error) when !session.isLoading => ErrorView(
                    error: error, fallback: 'Could not create the lesson.', onRetry: () => ref.invalidate(provider)),
                AsyncData(:final value) when value.result != null =>
                  LessonResultView(lesson: value.lesson, result: value.result!),
                AsyncData(:final value) when value.steps.isEmpty =>
                  Center(child: Text('This lesson has no exercises.', style: Typo.bodyText)),
                AsyncData(:final value) => _Steps(articleId: articleId, session: value),
                _ => Padding(
                    padding: const EdgeInsets.all(Space.screen),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      const Label('Writing your questions'),
                      const SizedBox(height: 10),
                      Text('Preparing your lesson…', style: Typo.sectionTitle),
                      const SizedBox(height: 20),
                      const Skeleton(lines: 8),
                    ]),
                  ),
              },
            ),
          ]),
        ),
      ),
    );
  }
}

class _Steps extends ConsumerWidget {
  const _Steps({required this.articleId, required this.session});

  final int articleId;
  final LessonSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(lessonControllerProvider(articleId).notifier);
    final s = session;
    final lesson = s.lesson;
    final current = s.current;
    final Widget step = switch (current) {
      VocabStep(:final index) => VocabCardStep(
          item: lesson.vocabulary[index],
          saved: s.saved.contains(index),
          error: s.saveErrors[index],
          onSave: () => controller.saveWord(index),
        ),
      GrammarStep() => GrammarStepView(note: lesson.grammar!),
      QuestionStep(:final index) => QuestionStepView(
          question: lesson.questions[index],
          check: s.checks[lesson.questions[index].index],
          checking: s.checking == lesson.questions[index].index,
          error: s.checkError,
          onAnswer: (chosen) => controller.answer(lesson.questions[index].index, chosen),
        ),
      BlankStep(:final index) => BlankStepView(
          blank: lesson.blanks[index],
          value: s.blanks[lesson.blanks[index].index] ?? '',
          onChanged: (text) => controller.setBlank(lesson.blanks[index].index, text),
        ),
    };
    final next = s.isLast ? null : s.steps[s.step + 1];
    final check = current is QuestionStep ? s.checks[lesson.questions[current.index].index] : null;
    final nav = LessonNavBar(
      onPaper: check != null,
      canGoBack: s.step > 0,
      isLast: s.isLast,
      canContinue: s.canContinue,
      submitting: s.submitting,
      nextLabel: next is QuestionStep ? 'Next question' : 'Next',
      onBack: controller.back,
      onNext: controller.next,
      onFinish: controller.submit,
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(Space.screen, 22, Space.screen, 16),
          child: KeyedSubtree(key: ValueKey(s.step), child: step),
        ),
      ),
      if (s.submitError != null)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: Text(s.submitError!, style: Typo.body(14, color: Signal.error)),
        ),
      if (check != null)
        ClueSheet(check: check, child: nav)
      else
        Padding(padding: const EdgeInsets.fromLTRB(Space.screen, 8, Space.screen, 16), child: nav),
    ]);
  }
}
