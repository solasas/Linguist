// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_check.freezed.dart';
part 'question_check.g.dart';

@Freezed()
abstract class QuestionCheck with _$QuestionCheck {
  const factory QuestionCheck({
    int? index,
    int? chosenIndex,
    bool? correct,
    int? correctIndex,
    String? explanation,
    String? evidence,
  }) = _QuestionCheck;
  
  factory QuestionCheck.fromJson(Map<String, Object?> json) => _$QuestionCheckFromJson(json);
}
