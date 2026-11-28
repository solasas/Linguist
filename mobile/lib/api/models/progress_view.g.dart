// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProgressView _$ProgressViewFromJson(Map<String, dynamic> json) =>
    _ProgressView(
      language: json['language'] as String?,
      cefrLevel: json['cefrLevel'] as String?,
      cefrLevelSource: json['cefrLevelSource'] as String?,
      streakDays: (json['streakDays'] as num?)?.toInt(),
      activeToday: json['activeToday'] as bool?,
      todayMinutes: (json['todayMinutes'] as num?)?.toInt(),
      dailyGoalMinutes: (json['dailyGoalMinutes'] as num?)?.toInt(),
      wordsSaved: (json['wordsSaved'] as num?)?.toInt(),
      wordsMastered: (json['wordsMastered'] as num?)?.toInt(),
      wordsDue: (json['wordsDue'] as num?)?.toInt(),
      lessonsCompleted: (json['lessonsCompleted'] as num?)?.toInt(),
      averageLessonScore: (json['averageLessonScore'] as num?)?.toDouble(),
      weakAreas: (json['weakAreas'] as List<dynamic>?)
          ?.map((e) => WeakArea.fromJson(e as Map<String, dynamic>))
          .toList(),
      articlesPerDay: (json['articlesPerDay'] as List<dynamic>?)
          ?.map((e) => DayCount.fromJson(e as Map<String, dynamic>))
          .toList(),
      week: (json['week'] as List<dynamic>?)
          ?.map((e) => DayMinutes.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProgressViewToJson(_ProgressView instance) =>
    <String, dynamic>{
      'language': instance.language,
      'cefrLevel': instance.cefrLevel,
      'cefrLevelSource': instance.cefrLevelSource,
      'streakDays': instance.streakDays,
      'activeToday': instance.activeToday,
      'todayMinutes': instance.todayMinutes,
      'dailyGoalMinutes': instance.dailyGoalMinutes,
      'wordsSaved': instance.wordsSaved,
      'wordsMastered': instance.wordsMastered,
      'wordsDue': instance.wordsDue,
      'lessonsCompleted': instance.lessonsCompleted,
      'averageLessonScore': instance.averageLessonScore,
      'weakAreas': instance.weakAreas,
      'articlesPerDay': instance.articlesPerDay,
      'week': instance.week,
    };
