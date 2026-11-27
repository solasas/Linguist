// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonView _$LessonViewFromJson(Map<String, dynamic> json) => _LessonView(
  id: (json['id'] as num?)?.toInt(),
  articleId: (json['articleId'] as num?)?.toInt(),
  targetLanguage: json['targetLanguage'] as String?,
  cefrLevel: json['cefrLevel'] as String?,
  vocabulary: (json['vocabulary'] as List<dynamic>?)
      ?.map((e) => VocabItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  grammar: json['grammar'] == null
      ? null
      : GrammarNote.fromJson(json['grammar'] as Map<String, dynamic>),
  questions: (json['questions'] as List<dynamic>?)
      ?.map((e) => QuestionView.fromJson(e as Map<String, dynamic>))
      .toList(),
  fillInBlank: (json['fillInBlank'] as List<dynamic>?)
      ?.map((e) => FillBlankView.fromJson(e as Map<String, dynamic>))
      .toList(),
  model: json['model'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$LessonViewToJson(_LessonView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'articleId': instance.articleId,
      'targetLanguage': instance.targetLanguage,
      'cefrLevel': instance.cefrLevel,
      'vocabulary': instance.vocabulary,
      'grammar': instance.grammar,
      'questions': instance.questions,
      'fillInBlank': instance.fillInBlank,
      'model': instance.model,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
