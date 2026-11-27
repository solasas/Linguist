// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Options _$OptionsFromJson(Map<String, dynamic> json) => _Options(
  explanationLanguages: (json['explanationLanguages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  interfaceLanguages: (json['interfaceLanguages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  targetLanguages: (json['targetLanguages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  cefrLevels: (json['cefrLevels'] as List<dynamic>?)
      ?.map((e) => OptionsCefrLevels.fromJson(e as String))
      .toList(),
  interestSuggestions: (json['interestSuggestions'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  minDailyGoalMinutes: (json['minDailyGoalMinutes'] as num?)?.toInt(),
  maxDailyGoalMinutes: (json['maxDailyGoalMinutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$OptionsToJson(_Options instance) => <String, dynamic>{
  'explanationLanguages': instance.explanationLanguages,
  'interfaceLanguages': instance.interfaceLanguages,
  'targetLanguages': instance.targetLanguages,
  'cefrLevels': instance.cefrLevels
      ?.map((e) => _$OptionsCefrLevelsEnumMap[e]!)
      .toList(),
  'interestSuggestions': instance.interestSuggestions,
  'minDailyGoalMinutes': instance.minDailyGoalMinutes,
  'maxDailyGoalMinutes': instance.maxDailyGoalMinutes,
};

const _$OptionsCefrLevelsEnumMap = {
  OptionsCefrLevels.a1: 'A1',
  OptionsCefrLevels.a2: 'A2',
  OptionsCefrLevels.b1: 'B1',
  OptionsCefrLevels.b2: 'B2',
  OptionsCefrLevels.c1: 'C1',
  OptionsCefrLevels.c2: 'C2',
  OptionsCefrLevels.$unknown: r'$unknown',
};
