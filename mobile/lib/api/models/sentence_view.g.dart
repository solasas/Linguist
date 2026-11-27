// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SentenceView _$SentenceViewFromJson(Map<String, dynamic> json) =>
    _SentenceView(
      id: (json['id'] as num?)?.toInt(),
      position: (json['position'] as num?)?.toInt(),
      text: json['text'] as String?,
    );

Map<String, dynamic> _$SentenceViewToJson(_SentenceView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'position': instance.position,
      'text': instance.text,
    };
