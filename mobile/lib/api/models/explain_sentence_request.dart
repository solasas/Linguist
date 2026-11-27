// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'explain_sentence_request.freezed.dart';
part 'explain_sentence_request.g.dart';

@Freezed()
abstract class ExplainSentenceRequest with _$ExplainSentenceRequest {
  const factory ExplainSentenceRequest({
    required int sentenceId,
  }) = _ExplainSentenceRequest;
  
  factory ExplainSentenceRequest.fromJson(Map<String, Object?> json) => _$ExplainSentenceRequestFromJson(json);
}
