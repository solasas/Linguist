// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_explanation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SentenceExplanation _$SentenceExplanationFromJson(Map<String, dynamic> json) =>
    _SentenceExplanation(
      translation: json['translation'] as String,
      explanation: json['explanation'] as String,
      keyWords: (json['keyWords'] as List<dynamic>)
          .map((e) => KeyWord.fromJson(e as Map<String, dynamic>))
          .toList(),
      grammarNote: json['grammarNote'] == null
          ? null
          : GrammarNote.fromJson(json['grammarNote'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SentenceExplanationToJson(
  _SentenceExplanation instance,
) => <String, dynamic>{
  'translation': instance.translation,
  'explanation': instance.explanation,
  'keyWords': instance.keyWords,
  'grammarNote': instance.grammarNote,
};
