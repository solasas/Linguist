// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DayCount _$DayCountFromJson(Map<String, dynamic> json) => _DayCount(
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  count: (json['count'] as num?)?.toInt(),
);

Map<String, dynamic> _$DayCountToJson(_DayCount instance) => <String, dynamic>{
  'date': instance.date?.toIso8601String(),
  'count': instance.count,
};
