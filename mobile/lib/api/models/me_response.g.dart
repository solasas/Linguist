// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MeResponse _$MeResponseFromJson(Map<String, dynamic> json) => _MeResponse(
  user: json['user'] == null
      ? null
      : UserView.fromJson(json['user'] as Map<String, dynamic>),
  profile: json['profile'] == null
      ? null
      : ProfileView.fromJson(json['profile'] as Map<String, dynamic>),
  languages: (json['languages'] as List<dynamic>?)
      ?.map((e) => LanguageView.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MeResponseToJson(_MeResponse instance) =>
    <String, dynamic>{
      'user': instance.user,
      'profile': instance.profile,
      'languages': instance.languages,
    };
