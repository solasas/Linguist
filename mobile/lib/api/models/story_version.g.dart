// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_version.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoryVersion _$StoryVersionFromJson(Map<String, dynamic> json) =>
    _StoryVersion(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      source: json['source'] as String?,
      publishedAt: json['publishedAt'] == null
          ? null
          : DateTime.parse(json['publishedAt'] as String),
      cefrEstimate: json['cefrEstimate'] as String?,
      readingMinutes: (json['readingMinutes'] as num?)?.toInt(),
      knownPercent: (json['knownPercent'] as num?)?.toInt(),
      newWordCount: (json['newWordCount'] as num?)?.toInt(),
      opened: json['opened'] as bool?,
    );

Map<String, dynamic> _$StoryVersionToJson(_StoryVersion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'source': instance.source,
      'publishedAt': instance.publishedAt?.toIso8601String(),
      'cefrEstimate': instance.cefrEstimate,
      'readingMinutes': instance.readingMinutes,
      'knownPercent': instance.knownPercent,
      'newWordCount': instance.newWordCount,
      'opened': instance.opened,
    };
