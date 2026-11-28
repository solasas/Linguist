// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_view.freezed.dart';
part 'question_view.g.dart';

@Freezed()
abstract class QuestionView with _$QuestionView {
  const factory QuestionView({
    int? index,
    String? question,
    String? questionTranslation,
    List<String>? options,
  }) = _QuestionView;
  
  factory QuestionView.fromJson(Map<String, Object?> json) => _$QuestionViewFromJson(json);
}
