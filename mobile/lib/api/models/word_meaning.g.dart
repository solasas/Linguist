// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_meaning.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WordMeaning _$WordMeaningFromJson(Map<String, dynamic> json) => _WordMeaning(
  lemma: json['lemma'] as String,
  partOfSpeech: json['partOfSpeech'] as String,
  meaningInContext: json['meaningInContext'] as String,
  otherMeanings: (json['otherMeanings'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  example: Example.fromJson(json['example'] as Map<String, dynamic>),
  cefrLevel: json['cefrLevel'] as String,
  gender: json['gender'] as String?,
  parts: (json['parts'] as List<dynamic>?)
      ?.map((e) => WordPart.fromJson(e as Map<String, dynamic>))
      .toList(),
  sentenceTranslation: json['sentenceTranslation'] as String?,
  tip: json['tip'] as String?,
);

Map<String, dynamic> _$WordMeaningToJson(_WordMeaning instance) =>
    <String, dynamic>{
      'lemma': instance.lemma,
      'partOfSpeech': instance.partOfSpeech,
      'meaningInContext': instance.meaningInContext,
      'otherMeanings': instance.otherMeanings,
      'example': instance.example,
      'cefrLevel': instance.cefrLevel,
      'gender': instance.gender,
      'parts': instance.parts,
      'sentenceTranslation': instance.sentenceTranslation,
      'tip': instance.tip,
    };
