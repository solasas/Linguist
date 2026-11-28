// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'day_minutes.freezed.dart';
part 'day_minutes.g.dart';

@Freezed()
abstract class DayMinutes with _$DayMinutes {
  const factory DayMinutes({
    DateTime? date,
    int? minutes,
    bool? active,
  }) = _DayMinutes;
  
  factory DayMinutes.fromJson(Map<String, Object?> json) => _$DayMinutesFromJson(json);
}
