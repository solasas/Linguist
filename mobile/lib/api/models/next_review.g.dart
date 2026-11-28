// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NextReview _$NextReviewFromJson(Map<String, dynamic> json) => _NextReview(
  againDays: (json['againDays'] as num?)?.toInt(),
  hardDays: (json['hardDays'] as num?)?.toInt(),
  goodDays: (json['goodDays'] as num?)?.toInt(),
  easyDays: (json['easyDays'] as num?)?.toInt(),
);

Map<String, dynamic> _$NextReviewToJson(_NextReview instance) =>
    <String, dynamic>{
      'againDays': instance.againDays,
      'hardDays': instance.hardDays,
      'goodDays': instance.goodDays,
      'easyDays': instance.easyDays,
    };
