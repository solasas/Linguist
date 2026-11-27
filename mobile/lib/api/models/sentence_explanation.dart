// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'grammar_note.dart';
import 'key_word.dart';

part 'sentence_explanation.freezed.dart';
part 'sentence_explanation.g.dart';

@Freezed()
abstract class SentenceExplanation with _$SentenceExplanation {
  const factory SentenceExplanation({
    required String translation,
    required String explanation,
    required List<KeyWord> keyWords,
    GrammarNote? grammarNote,
  }) = _SentenceExplanation;
  
  factory SentenceExplanation.fromJson(Map<String, Object?> json) => _$SentenceExplanationFromJson(json);
}
