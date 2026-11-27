// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_language_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddLanguageRequest _$AddLanguageRequestFromJson(Map<String, dynamic> json) =>
    _AddLanguageRequest(
      targetLanguage: json['targetLanguage'] as String,
      cefrLevel: AddLanguageRequestCefrLevel.fromJson(
        json['cefrLevel'] as String,
      ),
    );

Map<String, dynamic> _$AddLanguageRequestToJson(_AddLanguageRequest instance) =>
    <String, dynamic>{
      'targetLanguage': instance.targetLanguage,
      'cefrLevel': _$AddLanguageRequestCefrLevelEnumMap[instance.cefrLevel]!,
    };

const _$AddLanguageRequestCefrLevelEnumMap = {
  AddLanguageRequestCefrLevel.a1: 'A1',
  AddLanguageRequestCefrLevel.a2: 'A2',
  AddLanguageRequestCefrLevel.b1: 'B1',
  AddLanguageRequestCefrLevel.b2: 'B2',
  AddLanguageRequestCefrLevel.c1: 'C1',
  AddLanguageRequestCefrLevel.c2: 'C2',
  AddLanguageRequestCefrLevel.$unknown: r'$unknown',
};
