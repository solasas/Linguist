// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'day_count.freezed.dart';
part 'day_count.g.dart';

@Freezed()
abstract class DayCount with _$DayCount {
  const factory DayCount({
    DateTime? date,
    int? count,
  }) = _DayCount;
  
  factory DayCount.fromJson(Map<String, Object?> json) => _$DayCountFromJson(json);
}
