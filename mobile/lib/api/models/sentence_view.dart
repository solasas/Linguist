// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'word_span.dart';

part 'sentence_view.freezed.dart';
part 'sentence_view.g.dart';

@Freezed()
abstract class SentenceView with _$SentenceView {
  const factory SentenceView({
    int? id,
    int? position,
    String? text,
    List<WordSpan>? newWords,
    bool? tooHard,
  }) = _SentenceView;
  
  factory SentenceView.fromJson(Map<String, Object?> json) => _$SentenceViewFromJson(json);
}
