// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewResult _$ReviewResultFromJson(Map<String, dynamic> json) =>
    _ReviewResult(
      id: (json['id'] as num?)?.toInt(),
      grade: (json['grade'] as num?)?.toInt(),
      ease: (json['ease'] as num?)?.toDouble(),
      intervalDays: (json['intervalDays'] as num?)?.toInt(),
      repetitions: (json['repetitions'] as num?)?.toInt(),
      dueAt: json['dueAt'] == null
          ? null
          : DateTime.parse(json['dueAt'] as String),
      lastReviewedAt: json['lastReviewedAt'] == null
          ? null
          : DateTime.parse(json['lastReviewedAt'] as String),
    );

Map<String, dynamic> _$ReviewResultToJson(_ReviewResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'grade': instance.grade,
      'ease': instance.ease,
      'intervalDays': instance.intervalDays,
      'repetitions': instance.repetitions,
      'dueAt': instance.dueAt?.toIso8601String(),
      'lastReviewedAt': instance.lastReviewedAt?.toIso8601String(),
    };
