// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'fill_blank_result.dart';
import 'question_result.dart';

part 'attempt_result.freezed.dart';
part 'attempt_result.g.dart';

@Freezed()
abstract class AttemptResult with _$AttemptResult {
  const factory AttemptResult({
    int? attemptId,
    int? lessonId,
    double? score,
    int? correct,
    int? total,
    List<QuestionResult>? questions,
    List<FillBlankResult>? fillInBlank,
    DateTime? completedAt,
  }) = _AttemptResult;
  
  factory AttemptResult.fromJson(Map<String, Object?> json) => _$AttemptResultFromJson(json);
}
