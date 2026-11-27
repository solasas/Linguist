// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'feedback_request_category.dart';

part 'feedback_request.freezed.dart';
part 'feedback_request.g.dart';

@Freezed()
abstract class FeedbackRequest with _$FeedbackRequest {
  const factory FeedbackRequest({
    required FeedbackRequestCategory category,
    required String message,
    String? screen,
    String? appVersion,
    String? platform,
  }) = _FeedbackRequest;
  
  factory FeedbackRequest.fromJson(Map<String, Object?> json) => _$FeedbackRequestFromJson(json);
}
