// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simpler_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SimplerView _$SimplerViewFromJson(Map<String, dynamic> json) => _SimplerView(
  messageId: (json['messageId'] as num?)?.toInt(),
  text: json['text'] as String?,
  translation: json['translation'] as String?,
);

Map<String, dynamic> _$SimplerViewToJson(_SimplerView instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'text': instance.text,
      'translation': instance.translation,
    };
