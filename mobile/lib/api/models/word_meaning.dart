// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'example.dart';
import 'word_part.dart';

part 'word_meaning.freezed.dart';
part 'word_meaning.g.dart';

@Freezed()
abstract class WordMeaning with _$WordMeaning {
  const factory WordMeaning({
    required String lemma,
    required String partOfSpeech,
    required String meaningInContext,
    required List<String> otherMeanings,
    required Example example,
    required String cefrLevel,
    String? gender,
    List<WordPart>? parts,
    String? sentenceTranslation,
    String? tip,
  }) = _WordMeaning;
  
  factory WordMeaning.fromJson(Map<String, Object?> json) => _$WordMeaningFromJson(json);
}
