// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageView _$MessageViewFromJson(Map<String, dynamic> json) => _MessageView(
  id: (json['id'] as num?)?.toInt(),
  role: json['role'] as String?,
  text: json['text'] as String?,
  corrections: (json['corrections'] as List<dynamic>?)
      ?.map((e) => Correction.fromJson(e as Map<String, dynamic>))
      .toList(),
  followUp: json['followUp'] as String?,
  translation: json['translation'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$MessageViewToJson(_MessageView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'text': instance.text,
      'corrections': instance.corrections,
      'followUp': instance.followUp,
      'translation': instance.translation,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
