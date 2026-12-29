// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_version.freezed.dart';
part 'story_version.g.dart';

@Freezed()
abstract class StoryVersion with _$StoryVersion {
  const factory StoryVersion({
    int? id,
    String? title,
    String? source,
    DateTime? publishedAt,
    String? cefrEstimate,
    int? readingMinutes,
    int? knownPercent,
    int? newWordCount,
    bool? opened,
  }) = _StoryVersion;
  
  factory StoryVersion.fromJson(Map<String, Object?> json) => _$StoryVersionFromJson(json);
}
