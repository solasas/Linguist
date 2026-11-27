import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/session_tracker.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/skeleton.dart';
import 'lesson_controller.dart';
import 'lesson_data.dart';
import 'widgets/blank_step.dart';
import 'widgets/grammar_step.dart';
import 'widgets/lesson_nav_bar.dart';
import 'widgets/lesson_result_view.dart';
import 'widgets/question_step.dart';
import 'widgets/vocab_card_step.dart';

/// The article's lesson as steps with a progress bar, then the graded result.
class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key, required this.articleId});

  final int articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = lessonControllerProvider(articleId);
    final session = ref.watch(provider);
    final value = session.value;
    return SessionScope(
      kind: SessionKind.lesson,
      child: Scaffold(
        appBar: AppBar(
          title: Text(value?.result != null ? 'Lesson result' : 'Lesson'),
          bottom: value == null || value.result != null
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(4),
                  child: LinearProgressIndicator(key: const Key('lesson-progress'), value: value.progress),
                ),
        ),
        body: switch (session) {
          AsyncError(:final error) when !session.isLoading => ErrorView(
            error: error,
            fallback: 'Could not create the lesson.',
            onRetry: () => ref.invalidate(provider),
          ),
          AsyncData(:final value) when value.result != null => LessonResultView(
            lesson: value.lesson,
            result: value.result!,
          ),
          AsyncData(:final value) when value.steps.isEmpty => const Center(
            child: Text('This lesson has no exercises.'),
          ),
          AsyncData(:final value) => _Steps(articleId: articleId, session: value),
          _ => const Padding(
            padding: EdgeInsets.all(24),
            child: Column(children: [Text('Preparing your lesson…'), SizedBox(height: 16), Skeleton(lines: 8)]),
          ),
        },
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
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Step ${s.step + 1} of ${s.steps.length}', key: const Key('lesson-step')),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                child: KeyedSubtree(key: ValueKey(s.step), child: step),
              ),
            ),
            if (s.submitError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(s.submitError!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            LessonNavBar(
              canGoBack: s.step > 0,
              isLast: s.isLast,
              canContinue: s.canContinue,
              submitting: s.submitting,
              onBack: controller.back,
              onNext: controller.next,
              onFinish: controller.submit,
            ),
          ],
        ),
      ),
    );
  }
}
