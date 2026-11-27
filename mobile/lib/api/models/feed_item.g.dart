// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedItem _$FeedItemFromJson(Map<String, dynamic> json) => _FeedItem(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  source: json['source'] as String?,
  publishedAt: json['publishedAt'] == null
      ? null
      : DateTime.parse(json['publishedAt'] as String),
  cefrEstimate: json['cefrEstimate'] as String?,
  readingMinutes: (json['readingMinutes'] as num?)?.toInt(),
  teaser: json['teaser'] as String?,
);

Map<String, dynamic> _$FeedItemToJson(_FeedItem instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'source': instance.source,
  'publishedAt': instance.publishedAt?.toIso8601String(),
  'cefrEstimate': instance.cefrEstimate,
  'readingMinutes': instance.readingMinutes,
  'teaser': instance.teaser,
};
