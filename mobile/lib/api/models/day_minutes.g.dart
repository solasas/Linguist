// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_minutes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DayMinutes _$DayMinutesFromJson(Map<String, dynamic> json) => _DayMinutes(
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  minutes: (json['minutes'] as num?)?.toInt(),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$DayMinutesToJson(_DayMinutes instance) =>
    <String, dynamic>{
      'date': instance.date?.toIso8601String(),
      'minutes': instance.minutes,
      'active': instance.active,
    };
