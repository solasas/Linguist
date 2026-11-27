// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fill_blank_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FillBlankResult _$FillBlankResultFromJson(Map<String, dynamic> json) =>
    _FillBlankResult(
      index: (json['index'] as num?)?.toInt(),
      given: json['given'] as String?,
      answer: json['answer'] as String?,
      correct: json['correct'] as bool?,
    );

Map<String, dynamic> _$FillBlankResultToJson(_FillBlankResult instance) =>
    <String, dynamic>{
      'index': instance.index,
      'given': instance.given,
      'answer': instance.answer,
      'correct': instance.correct,
    };
