// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocab_item.freezed.dart';
part 'vocab_item.g.dart';

@Freezed()
abstract class VocabItem with _$VocabItem {
  const factory VocabItem({
    required String lemma,
    required String meaning,
    required String sentenceFromArticle,
  }) = _VocabItem;
  
  factory VocabItem.fromJson(Map<String, Object?> json) => _$VocabItemFromJson(json);
}
