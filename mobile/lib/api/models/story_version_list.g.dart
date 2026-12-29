// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_version_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoryVersionList _$StoryVersionListFromJson(Map<String, dynamic> json) =>
    _StoryVersionList(
      versions: (json['versions'] as List<dynamic>?)
          ?.map((e) => StoryVersion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoryVersionListToJson(_StoryVersionList instance) =>
    <String, dynamic>{'versions': instance.versions};
