// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserView _$UserViewFromJson(Map<String, dynamic> json) => _UserView(
  id: json['id'] as String?,
  email: json['email'] as String?,
  memberSince: json['memberSince'] == null
      ? null
      : DateTime.parse(json['memberSince'] as String),
);

Map<String, dynamic> _$UserViewToJson(_UserView instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'memberSince': instance.memberSince?.toIso8601String(),
};
