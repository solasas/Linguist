// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fill_blank_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FillBlankView _$FillBlankViewFromJson(Map<String, dynamic> json) =>
    _FillBlankView(
      index: (json['index'] as num?)?.toInt(),
      sentenceWithBlank: json['sentenceWithBlank'] as String?,
      hint: json['hint'] as String?,
    );

Map<String, dynamic> _$FillBlankViewToJson(_FillBlankView instance) =>
    <String, dynamic>{
      'index': instance.index,
      'sentenceWithBlank': instance.sentenceWithBlank,
      'hint': instance.hint,
    };
