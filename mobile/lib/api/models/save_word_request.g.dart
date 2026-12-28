// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_word_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SaveWordRequest _$SaveWordRequestFromJson(Map<String, dynamic> json) =>
    _SaveWordRequest(
      sourceContentItemId: (json['sourceContentItemId'] as num).toInt(),
      sentenceId: (json['sentenceId'] as num).toInt(),
      surfaceForm: json['surfaceForm'] as String,
      vocabularyItemId: (json['vocabularyItemId'] as num?)?.toInt(),
      lemma: json['lemma'] as String?,
      easierKey: json['easierKey'] as String?,
    );

Map<String, dynamic> _$SaveWordRequestToJson(_SaveWordRequest instance) =>
    <String, dynamic>{
      'sourceContentItemId': instance.sourceContentItemId,
      'sentenceId': instance.sentenceId,
      'surfaceForm': instance.surfaceForm,
      'vocabularyItemId': instance.vocabularyItemId,
      'lemma': instance.lemma,
      'easierKey': instance.easierKey,
    };
