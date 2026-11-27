// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConversationView _$ConversationViewFromJson(Map<String, dynamic> json) =>
    _ConversationView(
      id: (json['id'] as num?)?.toInt(),
      contentItemId: (json['contentItemId'] as num?)?.toInt(),
      articleTitle: json['articleTitle'] as String?,
      focusCategory: json['focusCategory'] as String?,
      targetLanguage: json['targetLanguage'] as String?,
      cefrLevel: json['cefrLevel'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => MessageView.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConversationViewToJson(_ConversationView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contentItemId': instance.contentItemId,
      'articleTitle': instance.articleTitle,
      'focusCategory': instance.focusCategory,
      'targetLanguage': instance.targetLanguage,
      'cefrLevel': instance.cefrLevel,
      'createdAt': instance.createdAt?.toIso8601String(),
      'messages': instance.messages,
    };
