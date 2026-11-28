// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_span.freezed.dart';
part 'word_span.g.dart';

@Freezed()
abstract class WordSpan with _$WordSpan {
  const factory WordSpan({
    int? start,
    int? end,
  }) = _WordSpan;
  
  factory WordSpan.fromJson(Map<String, Object?> json) => _$WordSpanFromJson(json);
}
