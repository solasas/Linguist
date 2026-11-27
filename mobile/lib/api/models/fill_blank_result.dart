// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'fill_blank_result.freezed.dart';
part 'fill_blank_result.g.dart';

@Freezed()
abstract class FillBlankResult with _$FillBlankResult {
  const factory FillBlankResult({
    int? index,
    String? given,
    String? answer,
    bool? correct,
  }) = _FillBlankResult;
  
  factory FillBlankResult.fromJson(Map<String, Object?> json) => _$FillBlankResultFromJson(json);
}
