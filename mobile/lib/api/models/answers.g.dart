// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answers.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Answers _$AnswersFromJson(Map<String, dynamic> json) => _Answers(
  questions: (json['questions'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  fillInBlank: (json['fillInBlank'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$AnswersToJson(_Answers instance) => <String, dynamic>{
  'questions': instance.questions,
  'fillInBlank': instance.fillInBlank,
};
