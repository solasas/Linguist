// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'message_view.dart';

part 'turn_result.freezed.dart';
part 'turn_result.g.dart';

@Freezed()
abstract class TurnResult with _$TurnResult {
  const factory TurnResult({
    MessageView? learner,
    MessageView? tutor,
  }) = _TurnResult;
  
  factory TurnResult.fromJson(Map<String, Object?> json) => _$TurnResultFromJson(json);
}
