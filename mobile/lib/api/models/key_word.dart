// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'key_word.freezed.dart';
part 'key_word.g.dart';

@Freezed()
abstract class KeyWord with _$KeyWord {
  const factory KeyWord({
    required String word,
    required String lemma,
    required String meaning,
    String? note,
  }) = _KeyWord;
  
  factory KeyWord.fromJson(Map<String, Object?> json) => _$KeyWordFromJson(json);
}
