// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'easier_sentence_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EasierSentenceView _$EasierSentenceViewFromJson(Map<String, dynamic> json) =>
    _EasierSentenceView(
      sentenceId: (json['sentenceId'] as num?)?.toInt(),
      text: json['text'] as String?,
      newWords: (json['newWords'] as List<dynamic>?)
          ?.map((e) => WordSpan.fromJson(e as Map<String, dynamic>))
          .toList(),
      easierKey: json['easierKey'] as String?,
    );

Map<String, dynamic> _$EasierSentenceViewToJson(_EasierSentenceView instance) =>
    <String, dynamic>{
      'sentenceId': instance.sentenceId,
      'text': instance.text,
      'newWords': instance.newWords,
      'easierKey': instance.easierKey,
    };
