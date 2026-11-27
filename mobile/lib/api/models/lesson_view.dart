// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'fill_blank_view.dart';
import 'grammar_note.dart';
import 'question_view.dart';
import 'vocab_item.dart';

part 'lesson_view.freezed.dart';
part 'lesson_view.g.dart';

@Freezed()
abstract class LessonView with _$LessonView {
  const factory LessonView({
    int? id,
    int? articleId,
    String? targetLanguage,
    String? cefrLevel,
    List<VocabItem>? vocabulary,
    GrammarNote? grammar,
    List<QuestionView>? questions,
    List<FillBlankView>? fillInBlank,
    String? model,
    DateTime? createdAt,
  }) = _LessonView;
  
  factory LessonView.fromJson(Map<String, Object?> json) => _$LessonViewFromJson(json);
}
