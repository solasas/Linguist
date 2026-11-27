// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'add_language_request_cefr_level.dart';

part 'add_language_request.freezed.dart';
part 'add_language_request.g.dart';

@Freezed()
abstract class AddLanguageRequest with _$AddLanguageRequest {
  const factory AddLanguageRequest({
    required String targetLanguage,
    required AddLanguageRequestCefrLevel cefrLevel,
  }) = _AddLanguageRequest;
  
  factory AddLanguageRequest.fromJson(Map<String, Object?> json) => _$AddLanguageRequestFromJson(json);
}
