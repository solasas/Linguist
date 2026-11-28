// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'next_review.dart';
import 'word_meaning.dart';

part 'vocabulary_word.freezed.dart';
part 'vocabulary_word.g.dart';

@Freezed()
abstract class VocabularyWord with _$VocabularyWord {
  const factory VocabularyWord({
    int? id,
    int? vocabularyItemId,
    String? language,
    String? lemma,
    String? partOfSpeech,
    String? surfaceForm,
    int? sourceContentItemId,
    String? sourceTitle,
    int? sentenceId,
    String? sentence,
    WordMeaning? meaning,
    String? meaningText,
    double? ease,
    int? intervalDays,
    int? repetitions,
    DateTime? dueAt,
    DateTime? lastReviewedAt,
    bool? due,
    DateTime? savedAt,
    NextReview? nextReview,
  }) = _VocabularyWord;
  
  factory VocabularyWord.fromJson(Map<String, Object?> json) => _$VocabularyWordFromJson(json);
}
