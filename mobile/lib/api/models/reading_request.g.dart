// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingRequest _$ReadingRequestFromJson(Map<String, dynamic> json) =>
    _ReadingRequest(
      seenSentenceIds: (json['seenSentenceIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      taps: (json['taps'] as List<dynamic>)
          .map((e) => WordTap.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReadingRequestToJson(_ReadingRequest instance) =>
    <String, dynamic>{
      'seenSentenceIds': instance.seenSentenceIds,
      'taps': instance.taps,
    };
