// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileView _$ProfileViewFromJson(Map<String, dynamic> json) => _ProfileView(
  explanationLanguage: json['explanationLanguage'] as String?,
  interfaceLanguage: json['interfaceLanguage'] as String?,
  interests: (json['interests'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  dailyGoalMinutes: (json['dailyGoalMinutes'] as num?)?.toInt(),
  personalized: json['personalized'] as bool?,
  displayName: json['displayName'] as String?,
  shareTaps: json['shareTaps'] as bool?,
);

Map<String, dynamic> _$ProfileViewToJson(_ProfileView instance) =>
    <String, dynamic>{
      'explanationLanguage': instance.explanationLanguage,
      'interfaceLanguage': instance.interfaceLanguage,
      'interests': instance.interests,
      'dailyGoalMinutes': instance.dailyGoalMinutes,
      'personalized': instance.personalized,
      'displayName': instance.displayName,
      'shareTaps': instance.shareTaps,
    };
