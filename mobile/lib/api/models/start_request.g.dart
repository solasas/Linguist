// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StartRequest _$StartRequestFromJson(Map<String, dynamic> json) =>
    _StartRequest(
      contentItemId: (json['contentItemId'] as num?)?.toInt(),
      focusCategory: json['focusCategory'] == null
          ? null
          : StartRequestFocusCategory.fromJson(json['focusCategory'] as String),
    );

Map<String, dynamic> _$StartRequestToJson(
  _StartRequest instance,
) => <String, dynamic>{
  'contentItemId': instance.contentItemId,
  'focusCategory': _$StartRequestFocusCategoryEnumMap[instance.focusCategory],
};

const _$StartRequestFocusCategoryEnumMap = {
  StartRequestFocusCategory.grammar: 'GRAMMAR',
  StartRequestFocusCategory.vocabulary: 'VOCABULARY',
  StartRequestFocusCategory.spelling: 'SPELLING',
  StartRequestFocusCategory.wordOrder: 'WORD_ORDER',
  StartRequestFocusCategory.gender: 'GENDER',
  StartRequestFocusCategory.conjugation: 'CONJUGATION',
  StartRequestFocusCategory.preposition: 'PREPOSITION',
  StartRequestFocusCategory.punctuation: 'PUNCTUATION',
  StartRequestFocusCategory.other: 'OTHER',
  StartRequestFocusCategory.$unknown: r'$unknown',
};
