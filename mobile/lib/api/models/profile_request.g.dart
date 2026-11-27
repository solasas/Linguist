// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileRequest _$ProfileRequestFromJson(Map<String, dynamic> json) =>
    _ProfileRequest(
      explanationLanguage: json['explanationLanguage'] as String,
      interests: (json['interests'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      dailyGoalMinutes: (json['dailyGoalMinutes'] as num).toInt(),
      interfaceLanguage: json['interfaceLanguage'] as String?,
      displayName: json['displayName'] as String?,
    );

Map<String, dynamic> _$ProfileRequestToJson(_ProfileRequest instance) =>
    <String, dynamic>{
      'explanationLanguage': instance.explanationLanguage,
      'interests': instance.interests,
      'dailyGoalMinutes': instance.dailyGoalMinutes,
      'interfaceLanguage': instance.interfaceLanguage,
      'displayName': instance.displayName,
    };
