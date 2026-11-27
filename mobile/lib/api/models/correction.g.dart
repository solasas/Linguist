// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Correction _$CorrectionFromJson(Map<String, dynamic> json) => _Correction(
  original: json['original'] as String,
  corrected: json['corrected'] as String,
  explanation: json['explanation'] as String,
  category: CorrectionCategory.fromJson(json['category'] as String),
);

Map<String, dynamic> _$CorrectionToJson(_Correction instance) =>
    <String, dynamic>{
      'original': instance.original,
      'corrected': instance.corrected,
      'explanation': instance.explanation,
      'category': _$CorrectionCategoryEnumMap[instance.category]!,
    };

const _$CorrectionCategoryEnumMap = {
  CorrectionCategory.grammar: 'GRAMMAR',
  CorrectionCategory.vocabulary: 'VOCABULARY',
  CorrectionCategory.spelling: 'SPELLING',
  CorrectionCategory.wordOrder: 'WORD_ORDER',
  CorrectionCategory.gender: 'GENDER',
  CorrectionCategory.conjugation: 'CONJUGATION',
  CorrectionCategory.preposition: 'PREPOSITION',
  CorrectionCategory.punctuation: 'PUNCTUATION',
  CorrectionCategory.other: 'OTHER',
  CorrectionCategory.$unknown: r'$unknown',
};
