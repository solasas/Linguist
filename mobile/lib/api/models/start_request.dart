// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'start_request.freezed.dart';
part 'start_request.g.dart';

@Freezed()
abstract class StartRequest with _$StartRequest {
  const factory StartRequest({
    int? contentItemId,
  }) = _StartRequest;
  
  factory StartRequest.fromJson(Map<String, Object?> json) => _$StartRequestFromJson(json);
}
