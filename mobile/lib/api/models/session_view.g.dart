// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionView _$SessionViewFromJson(Map<String, dynamic> json) => _SessionView(
  id: (json['id'] as num?)?.toInt(),
  kind: json['kind'] as String?,
  startedAt: json['startedAt'] == null
      ? null
      : DateTime.parse(json['startedAt'] as String),
  endedAt: json['endedAt'] == null
      ? null
      : DateTime.parse(json['endedAt'] as String),
);

Map<String, dynamic> _$SessionViewToJson(_SessionView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'startedAt': instance.startedAt?.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
    };
