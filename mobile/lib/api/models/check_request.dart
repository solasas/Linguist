// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_request.freezed.dart';
part 'check_request.g.dart';

@Freezed()
abstract class CheckRequest with _$CheckRequest {
  const factory CheckRequest({
    required int chosenIndex,
  }) = _CheckRequest;
  
  factory CheckRequest.fromJson(Map<String, Object?> json) => _$CheckRequestFromJson(json);
}
