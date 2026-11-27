// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'answers.freezed.dart';
part 'answers.g.dart';

@Freezed()
abstract class Answers with _$Answers {
  const factory Answers({
    required List<int> questions,
    required List<String> fillInBlank,
  }) = _Answers;
  
  factory Answers.fromJson(Map<String, Object?> json) => _$AnswersFromJson(json);
}
