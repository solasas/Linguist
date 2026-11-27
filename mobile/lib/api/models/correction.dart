// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'correction_category.dart';

part 'correction.freezed.dart';
part 'correction.g.dart';

@Freezed()
abstract class Correction with _$Correction {
  const factory Correction({
    required String original,
    required String corrected,
    required String explanation,
    required CorrectionCategory category,
  }) = _Correction;
  
  factory Correction.fromJson(Map<String, Object?> json) => _$CorrectionFromJson(json);
}
