// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'answers.dart';

part 'attempt_request.freezed.dart';
part 'attempt_request.g.dart';

@Freezed()
abstract class AttemptRequest with _$AttemptRequest {
  const factory AttemptRequest({
    required Answers answers,
  }) = _AttemptRequest;
  
  factory AttemptRequest.fromJson(Map<String, Object?> json) => _$AttemptRequestFromJson(json);
}
