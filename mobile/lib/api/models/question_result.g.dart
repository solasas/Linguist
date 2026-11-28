// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionResult _$QuestionResultFromJson(Map<String, dynamic> json) =>
    _QuestionResult(
      index: (json['index'] as num?)?.toInt(),
      chosenIndex: (json['chosenIndex'] as num?)?.toInt(),
      correctIndex: (json['correctIndex'] as num?)?.toInt(),
      correct: json['correct'] as bool?,
      explanation: json['explanation'] as String?,
      evidence: json['evidence'] as String?,
    );

Map<String, dynamic> _$QuestionResultToJson(_QuestionResult instance) =>
    <String, dynamic>{
      'index': instance.index,
      'chosenIndex': instance.chosenIndex,
      'correctIndex': instance.correctIndex,
      'correct': instance.correct,
      'explanation': instance.explanation,
      'evidence': instance.evidence,
    };
