// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocabulary_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VocabularyList _$VocabularyListFromJson(Map<String, dynamic> json) =>
    _VocabularyList(
      words: (json['words'] as List<dynamic>?)
          ?.map((e) => VocabularyWord.fromJson(e as Map<String, dynamic>))
          .toList(),
      dueCount: (json['dueCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VocabularyListToJson(_VocabularyList instance) =>
    <String, dynamic>{'words': instance.words, 'dueCount': instance.dueCount};
