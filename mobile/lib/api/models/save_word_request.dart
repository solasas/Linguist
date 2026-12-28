// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'save_word_request.freezed.dart';
part 'save_word_request.g.dart';

@Freezed()
abstract class SaveWordRequest with _$SaveWordRequest {
  const factory SaveWordRequest({
    required int sourceContentItemId,
    required int sentenceId,
    required String surfaceForm,
    int? vocabularyItemId,
    String? lemma,
    String? easierKey,
  }) = _SaveWordRequest;
  
  factory SaveWordRequest.fromJson(Map<String, Object?> json) => _$SaveWordRequestFromJson(json);
}
