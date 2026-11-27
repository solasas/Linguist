// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedPage _$FeedPageFromJson(Map<String, dynamic> json) => _FeedPage(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => FeedItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
  hasMore: json['hasMore'] as bool?,
);

Map<String, dynamic> _$FeedPageToJson(_FeedPage instance) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'limit': instance.limit,
  'hasMore': instance.hasMore,
};
