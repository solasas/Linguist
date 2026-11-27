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

/// The article's lesson as steps under a segmented progress bar, then the graded result.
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
              padding: const EdgeInsets.fromLTRB(6, 8, Space.screenX, 8),
              child: Row(children: [
                IconButton(
                  tooltip: 'Close lesson',
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.close, size: 28, color: Palette.ink),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: inProgress
                      ? Semantics(
                          label: 'Step ${value.step + 1} of ${value.steps.length}',
                          excludeSemantics: true,
                          child: Segments(
                            key: const Key('lesson-progress'),
                            total: value.steps.length,
                            done: value.step,
                            current: value.step,
                          ),
                        )
                      : Text(value?.result != null ? 'LESSON RESULT' : 'LESSON', style: Typo.kicker),
                ),
              ]),
            ),
            Expanded(
              child: switch (session) {
                AsyncError(:final error) when !session.isLoading => ErrorView(
                    error: error,
                    fallback: 'Could not create the lesson.',
                    onRetry: () => ref.invalidate(provider),
                  ),
                AsyncData(:final value) when value.result != null =>
                  LessonResultView(lesson: value.lesson, result: value.result!),
                AsyncData(:final value) when value.steps.isEmpty =>
                  Center(child: Text('This lesson has no exercises.', style: Typo.body)),
                AsyncData(:final value) => _Steps(articleId: articleId, session: value),
                _ => Padding(
                    padding: const EdgeInsets.all(Space.screenX),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      const Kicker('Setting the type', color: Palette.vermilionText),
                      const SizedBox(height: 10),
                      Text('Preparing your lesson…', style: Typo.headlineM),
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
    final Widget step = switch (s.current) {
      VocabStep(:final index) => VocabCardStep(
          item: lesson.vocabulary[index],
          number: index + 1,
          total: lesson.vocabulary.length,
          saved: s.saved.contains(index),
          error: s.saveErrors[index],
          onSave: () => controller.saveWord(index),
        ),
      GrammarStep() => GrammarStepView(note: lesson.grammar!),
      QuestionStep(:final index) => QuestionStepView(
          question: lesson.questions[index],
          number: index + 1,
          total: lesson.questions.length,
          check: s.checks[lesson.questions[index].index],
          checking: s.checking == lesson.questions[index].index,
          error: s.checkError,
          onAnswer: (chosen) => controller.answer(lesson.questions[index].index, chosen),
        ),
      BlankStep(:final index) => BlankStepView(
          blank: lesson.blanks[index],
          number: index + 1,
          total: lesson.blanks.length,
          value: s.blanks[lesson.blanks[index].index] ?? '',
          onChanged: (text) => controller.setBlank(lesson.blanks[index].index, text),
        ),
    };
    final next = s.isLast ? null : s.steps[s.step + 1];
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screenX, 18, Space.screenX, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Step ${s.step + 1} of ${s.steps.length}', key: const Key('lesson-step'), style: Typo.micro),
          const SizedBox(height: 14),
          Expanded(
            child: SingleChildScrollView(
              child: KeyedSubtree(key: ValueKey(s.step), child: step),
            ),
          ),
          if (s.submitError != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(s.submitError!, style: Typo.body.copyWith(color: Palette.vermilionText)),
            ),
          const SizedBox(height: 8),
          LessonNavBar(
            canGoBack: s.step > 0,
            isLast: s.isLast,
            canContinue: s.canContinue,
            submitting: s.submitting,
            nextLabel: switch (next) {
              QuestionStep() => 'Next question',
              VocabStep() => 'Next word',
              _ => 'Next',
            },
            onBack: controller.back,
            onNext: controller.next,
            onFinish: controller.submit,
          ),
        ],
      ),
    );
  }
}
