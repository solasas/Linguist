// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'feed_item.freezed.dart';
part 'feed_item.g.dart';

@Freezed()
abstract class FeedItem with _$FeedItem {
  const factory FeedItem({
    int? id,
    String? title,
    String? source,
    DateTime? publishedAt,
    String? cefrEstimate,
    int? readingMinutes,
    String? teaser,
    String? topic,
    int? knownPercent,
    int? newWordCount,
    int? sources,
    int? openedVersions,
  }) = _FeedItem;
  
  factory FeedItem.fromJson(Map<String, Object?> json) => _$FeedItemFromJson(json);
}
