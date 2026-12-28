// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WordRequest _$WordRequestFromJson(Map<String, dynamic> json) => _WordRequest(
  surfaceForm: json['surfaceForm'] as String,
  sentenceId: (json['sentenceId'] as num).toInt(),
  easierKey: json['easierKey'] as String?,
);

Map<String, dynamic> _$WordRequestToJson(_WordRequest instance) =>
    <String, dynamic>{
      'surfaceForm': instance.surfaceForm,
      'sentenceId': instance.sentenceId,
      'easierKey': instance.easierKey,
    };
