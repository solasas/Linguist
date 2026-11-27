// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'start_session_request_kind.dart';

part 'start_session_request.freezed.dart';
part 'start_session_request.g.dart';

@Freezed()
abstract class StartSessionRequest with _$StartSessionRequest {
  const factory StartSessionRequest({
    required StartSessionRequestKind kind,
  }) = _StartSessionRequest;
  
  factory StartSessionRequest.fromJson(Map<String, Object?> json) => _$StartSessionRequestFromJson(json);
}
