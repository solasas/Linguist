// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_request.freezed.dart';
part 'profile_request.g.dart';

@Freezed()
abstract class ProfileRequest with _$ProfileRequest {
  const factory ProfileRequest({
    required String explanationLanguage,
    required List<String> interests,
    required int dailyGoalMinutes,
    String? interfaceLanguage,
    String? displayName,
  }) = _ProfileRequest;
  
  factory ProfileRequest.fromJson(Map<String, Object?> json) => _$ProfileRequestFromJson(json);
}
