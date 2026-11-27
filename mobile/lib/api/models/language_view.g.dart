// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LanguageView _$LanguageViewFromJson(Map<String, dynamic> json) =>
    _LanguageView(
      id: (json['id'] as num?)?.toInt(),
      targetLanguage: json['targetLanguage'] as String?,
      cefrLevel: json['cefrLevel'] == null
          ? null
          : LanguageViewCefrLevel.fromJson(json['cefrLevel'] as String),
      addedAt: json['addedAt'] == null
          ? null
          : DateTime.parse(json['addedAt'] as String),
    );

Map<String, dynamic> _$LanguageViewToJson(_LanguageView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'targetLanguage': instance.targetLanguage,
      'cefrLevel': _$LanguageViewCefrLevelEnumMap[instance.cefrLevel],
      'addedAt': instance.addedAt?.toIso8601String(),
    };

const _$LanguageViewCefrLevelEnumMap = {
  LanguageViewCefrLevel.a1: 'A1',
  LanguageViewCefrLevel.a2: 'A2',
  LanguageViewCefrLevel.b1: 'B1',
  LanguageViewCefrLevel.b2: 'B2',
  LanguageViewCefrLevel.c1: 'C1',
  LanguageViewCefrLevel.c2: 'C2',
  LanguageViewCefrLevel.$unknown: r'$unknown',
};
