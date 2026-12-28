// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'easier_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EasierRequest _$EasierRequestFromJson(Map<String, dynamic> json) =>
    _EasierRequest(
      sentenceIds: (json['sentenceIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$EasierRequestToJson(_EasierRequest instance) =>
    <String, dynamic>{'sentenceIds': instance.sentenceIds};
