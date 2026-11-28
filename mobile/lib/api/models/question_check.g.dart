// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_check.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionCheck _$QuestionCheckFromJson(Map<String, dynamic> json) =>
    _QuestionCheck(
      index: (json['index'] as num?)?.toInt(),
      chosenIndex: (json['chosenIndex'] as num?)?.toInt(),
      correct: json['correct'] as bool?,
      correctIndex: (json['correctIndex'] as num?)?.toInt(),
      explanation: json['explanation'] as String?,
      evidence: json['evidence'] as String?,
    );

Map<String, dynamic> _$QuestionCheckToJson(_QuestionCheck instance) =>
    <String, dynamic>{
      'index': instance.index,
      'chosenIndex': instance.chosenIndex,
      'correct': instance.correct,
      'correctIndex': instance.correctIndex,
      'explanation': instance.explanation,
      'evidence': instance.evidence,
    };
