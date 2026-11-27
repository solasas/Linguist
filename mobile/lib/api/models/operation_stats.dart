// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'operation_stats.freezed.dart';
part 'operation_stats.g.dart';

@Freezed()
abstract class OperationStats with _$OperationStats {
  const factory OperationStats({
    String? operation,
    int? reviewed,
    int? incorrect,
    double? errorRate,
  }) = _OperationStats;
  
  factory OperationStats.fromJson(Map<String, Object?> json) => _$OperationStatsFromJson(json);
}
