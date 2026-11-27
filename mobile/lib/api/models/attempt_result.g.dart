// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attempt_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttemptResult _$AttemptResultFromJson(Map<String, dynamic> json) =>
    _AttemptResult(
      attemptId: (json['attemptId'] as num?)?.toInt(),
      lessonId: (json['lessonId'] as num?)?.toInt(),
      score: (json['score'] as num?)?.toDouble(),
      correct: (json['correct'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      questions: (json['questions'] as List<dynamic>?)
          ?.map((e) => QuestionResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      fillInBlank: (json['fillInBlank'] as List<dynamic>?)
          ?.map((e) => FillBlankResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$AttemptResultToJson(_AttemptResult instance) =>
    <String, dynamic>{
      'attemptId': instance.attemptId,
      'lessonId': instance.lessonId,
      'score': instance.score,
      'correct': instance.correct,
      'total': instance.total,
      'questions': instance.questions,
      'fillInBlank': instance.fillInBlank,
      'completedAt': instance.completedAt?.toIso8601String(),
    };
