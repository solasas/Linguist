// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'word_span.dart';

part 'easier_sentence_view.freezed.dart';
part 'easier_sentence_view.g.dart';

@Freezed()
abstract class EasierSentenceView with _$EasierSentenceView {
  const factory EasierSentenceView({
    int? sentenceId,
    String? text,
    List<WordSpan>? newWords,
    String? easierKey,
  }) = _EasierSentenceView;
  
  factory EasierSentenceView.fromJson(Map<String, Object?> json) => _$EasierSentenceViewFromJson(json);
}
