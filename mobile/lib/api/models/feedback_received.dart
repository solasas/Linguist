// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'feedback_received.freezed.dart';
part 'feedback_received.g.dart';

@Freezed()
abstract class FeedbackReceived with _$FeedbackReceived {
  const factory FeedbackReceived({
    int? id,
  }) = _FeedbackReceived;
  
  factory FeedbackReceived.fromJson(Map<String, Object?> json) => _$FeedbackReceivedFromJson(json);
}
