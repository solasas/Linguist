// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_request.freezed.dart';
part 'word_request.g.dart';

@Freezed()
abstract class WordRequest with _$WordRequest {
  const factory WordRequest({
    required String surfaceForm,
    required int sentenceId,
    String? easierKey,
  }) = _WordRequest;
  
  factory WordRequest.fromJson(Map<String, Object?> json) => _$WordRequestFromJson(json);
}
