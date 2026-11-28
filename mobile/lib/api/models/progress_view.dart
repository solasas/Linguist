// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'day_count.dart';
import 'day_minutes.dart';
import 'weak_area.dart';

part 'progress_view.freezed.dart';
part 'progress_view.g.dart';

@Freezed()
abstract class ProgressView with _$ProgressView {
  const factory ProgressView({
    String? language,
    String? cefrLevel,
    String? cefrLevelSource,
    int? streakDays,
    bool? activeToday,
    int? todayMinutes,
    int? dailyGoalMinutes,
    int? wordsSaved,
    int? wordsMastered,
    int? wordsDue,
    int? lessonsCompleted,
    double? averageLessonScore,
    List<WeakArea>? weakAreas,
    List<DayCount>? articlesPerDay,
    List<DayMinutes>? week,
  }) = _ProgressView;
  
  factory ProgressView.fromJson(Map<String, Object?> json) => _$ProgressViewFromJson(json);
}
