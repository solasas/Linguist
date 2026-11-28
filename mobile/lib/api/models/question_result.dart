// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_result.freezed.dart';
part 'question_result.g.dart';

@Freezed()
abstract class QuestionResult with _$QuestionResult {
  const factory QuestionResult({
    int? index,
    int? chosenIndex,
    int? correctIndex,
    bool? correct,
    String? explanation,
    String? evidence,
  }) = _QuestionResult;
  
  factory QuestionResult.fromJson(Map<String, Object?> json) => _$QuestionResultFromJson(json);
}
