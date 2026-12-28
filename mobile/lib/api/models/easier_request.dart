// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'easier_request.freezed.dart';
part 'easier_request.g.dart';

@Freezed()
abstract class EasierRequest with _$EasierRequest {
  const factory EasierRequest({
    required List<int> sentenceIds,
  }) = _EasierRequest;
  
  factory EasierRequest.fromJson(Map<String, Object?> json) => _$EasierRequestFromJson(json);
}
