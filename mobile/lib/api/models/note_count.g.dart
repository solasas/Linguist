// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteCount _$NoteCountFromJson(Map<String, dynamic> json) => _NoteCount(
  note: json['note'] as String?,
  count: (json['count'] as num?)?.toInt(),
);

Map<String, dynamic> _$NoteCountToJson(_NoteCount instance) =>
    <String, dynamic>{'note': instance.note, 'count': instance.count};
