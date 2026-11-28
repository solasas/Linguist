import '../../api/export.dart';

class LessonQuestion {
  const LessonQuestion({required this.index, required this.question, required this.options, this.translation});

  final int index;
  final String question; // in the language being learned
  final String? translation; // in the explanation language (older lessons have none)
  final List<String> options;
}

class LessonBlank {
  const LessonBlank({required this.index, required this.sentenceWithBlank, this.hint});

  final int index;
  final String sentenceWithBlank; // contains "___"
  final String? hint;
}

/// A lesson as shown to the learner (no answers). Built from the generated [LessonView].
class LessonData {
  const LessonData({
    required this.id,
    required this.articleId,
    required this.vocabulary,
    required this.questions,
    required this.blanks,
    this.grammar,
  });

  final int id;
  final int articleId;
  final List<VocabItem> vocabulary;
  final GrammarNote? grammar;
  final List<LessonQuestion> questions;
  final List<LessonBlank> blanks;

  factory LessonData.fromApi(LessonView view) => LessonData(
        id: view.id!,
        articleId: view.articleId ?? 0,
        vocabulary: view.vocabulary ?? const [],
        grammar: view.grammar,
        questions: [
          for (final q in view.questions ?? const <QuestionView>[])
            if (q.index != null && q.question != null && (q.options?.isNotEmpty ?? false))
              LessonQuestion(index: q.index!, question: q.question!, options: q.options!,
                  translation: q.questionTranslation),
        ],
        blanks: [
          for (final b in view.fillInBlank ?? const <FillBlankView>[])
            if (b.index != null && b.sentenceWithBlank != null)
              LessonBlank(index: b.index!, sentenceWithBlank: b.sentenceWithBlank!, hint: b.hint),
        ],
      );
}

/// The lesson's steps in order: vocabulary cards, the grammar note, questions, then fill-in-the-blanks.
sealed class LessonStep {
  const LessonStep();
}

class VocabStep extends LessonStep {
  const VocabStep(this.index);
  final int index;
}

class GrammarStep extends LessonStep {
  const GrammarStep();
}

class QuestionStep extends LessonStep {
  const QuestionStep(this.index);
  final int index;
}

class BlankStep extends LessonStep {
  const BlankStep(this.index);
  final int index;
}

List<LessonStep> lessonSteps(LessonData lesson) => [
      for (var i = 0; i < lesson.vocabulary.length; i++) VocabStep(i),
      if (lesson.grammar != null) const GrammarStep(),
      for (var i = 0; i < lesson.questions.length; i++) QuestionStep(i),
      for (var i = 0; i < lesson.blanks.length; i++) BlankStep(i),
    ];
