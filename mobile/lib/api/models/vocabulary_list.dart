// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'vocabulary_word.dart';

part 'vocabulary_list.freezed.dart';
part 'vocabulary_list.g.dart';

@Freezed()
abstract class VocabularyList with _$VocabularyList {
  const factory VocabularyList({
    List<VocabularyWord>? words,
    int? dueCount,
  }) = _VocabularyList;
  
  factory VocabularyList.fromJson(Map<String, Object?> json) => _$VocabularyListFromJson(json);
}
