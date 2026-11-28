// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_part.freezed.dart';
part 'word_part.g.dart';

@Freezed()
abstract class WordPart with _$WordPart {
  const factory WordPart({
    required String text,
    required String meaning,
  }) = _WordPart;
  
  factory WordPart.fromJson(Map<String, Object?> json) => _$WordPartFromJson(json);
}
