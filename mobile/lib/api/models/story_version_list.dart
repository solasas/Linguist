// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'story_version.dart';

part 'story_version_list.freezed.dart';
part 'story_version_list.g.dart';

@Freezed()
abstract class StoryVersionList with _$StoryVersionList {
  const factory StoryVersionList({
    List<StoryVersion>? versions,
  }) = _StoryVersionList;
  
  factory StoryVersionList.fromJson(Map<String, Object?> json) => _$StoryVersionListFromJson(json);
}
