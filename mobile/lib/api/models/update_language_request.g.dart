// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_language_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateLanguageRequest _$UpdateLanguageRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateLanguageRequest(
  cefrLevel: UpdateLanguageRequestCefrLevel.fromJson(
    json['cefrLevel'] as String,
  ),
);

Map<String, dynamic> _$UpdateLanguageRequestToJson(
  _UpdateLanguageRequest instance,
) => <String, dynamic>{
  'cefrLevel': _$UpdateLanguageRequestCefrLevelEnumMap[instance.cefrLevel]!,
};

const _$UpdateLanguageRequestCefrLevelEnumMap = {
  UpdateLanguageRequestCefrLevel.a1: 'A1',
  UpdateLanguageRequestCefrLevel.a2: 'A2',
  UpdateLanguageRequestCefrLevel.b1: 'B1',
  UpdateLanguageRequestCefrLevel.b2: 'B2',
  UpdateLanguageRequestCefrLevel.c1: 'C1',
  UpdateLanguageRequestCefrLevel.c2: 'C2',
  UpdateLanguageRequestCefrLevel.$unknown: r'$unknown',
};
