// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionView _$QuestionViewFromJson(Map<String, dynamic> json) =>
    _QuestionView(
      index: (json['index'] as num?)?.toInt(),
      question: json['question'] as String?,
      questionTranslation: json['questionTranslation'] as String?,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QuestionViewToJson(_QuestionView instance) =>
    <String, dynamic>{
      'index': instance.index,
      'question': instance.question,
      'questionTranslation': instance.questionTranslation,
      'options': instance.options,
    };
