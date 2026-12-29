// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_tap.freezed.dart';
part 'word_tap.g.dart';

@Freezed()
abstract class WordTap with _$WordTap {
  const factory WordTap({
    required int sentenceId,
    required String surfaceForm,
  }) = _WordTap;
  
  factory WordTap.fromJson(Map<String, Object?> json) => _$WordTapFromJson(json);
}
