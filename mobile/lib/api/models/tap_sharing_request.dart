// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'tap_sharing_request.freezed.dart';
part 'tap_sharing_request.g.dart';

@Freezed()
abstract class TapSharingRequest with _$TapSharingRequest {
  const factory TapSharingRequest({
    required bool enabled,
  }) = _TapSharingRequest;
  
  factory TapSharingRequest.fromJson(Map<String, Object?> json) => _$TapSharingRequestFromJson(json);
}
