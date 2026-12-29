// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'preload_word.freezed.dart';
part 'preload_word.g.dart';

@Freezed()
abstract class PreloadWord with _$PreloadWord {
  const factory PreloadWord({
    int? sentenceId,
    String? surfaceForm,
  }) = _PreloadWord;
  
  factory PreloadWord.fromJson(Map<String, Object?> json) => _$PreloadWordFromJson(json);
}
