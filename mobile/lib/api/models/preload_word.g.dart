// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preload_word.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PreloadWord _$PreloadWordFromJson(Map<String, dynamic> json) => _PreloadWord(
  sentenceId: (json['sentenceId'] as num?)?.toInt(),
  surfaceForm: json['surfaceForm'] as String?,
);

Map<String, dynamic> _$PreloadWordToJson(_PreloadWord instance) =>
    <String, dynamic>{
      'sentenceId': instance.sentenceId,
      'surfaceForm': instance.surfaceForm,
    };
