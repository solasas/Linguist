// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'key_word.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KeyWord _$KeyWordFromJson(Map<String, dynamic> json) => _KeyWord(
  word: json['word'] as String,
  lemma: json['lemma'] as String,
  meaning: json['meaning'] as String,
  note: json['note'] as String?,
);

Map<String, dynamic> _$KeyWordToJson(_KeyWord instance) => <String, dynamic>{
  'word': instance.word,
  'lemma': instance.lemma,
  'meaning': instance.meaning,
  'note': instance.note,
};
