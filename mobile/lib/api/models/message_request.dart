// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_request.freezed.dart';
part 'message_request.g.dart';

@Freezed()
abstract class MessageRequest with _$MessageRequest {
  const factory MessageRequest({
    required String text,
  }) = _MessageRequest;
  
  factory MessageRequest.fromJson(Map<String, Object?> json) => _$MessageRequestFromJson(json);
}
