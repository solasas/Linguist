// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocab_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VocabItem _$VocabItemFromJson(Map<String, dynamic> json) => _VocabItem(
  lemma: json['lemma'] as String,
  meaning: json['meaning'] as String,
  sentenceFromArticle: json['sentenceFromArticle'] as String,
);

Map<String, dynamic> _$VocabItemToJson(_VocabItem instance) =>
    <String, dynamic>{
      'lemma': instance.lemma,
      'meaning': instance.meaning,
      'sentenceFromArticle': instance.sentenceFromArticle,
    };
