// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'easier_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EasierView _$EasierViewFromJson(Map<String, dynamic> json) => _EasierView(
  sentences: (json['sentences'] as List<dynamic>?)
      ?.map((e) => EasierSentenceView.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EasierViewToJson(_EasierView instance) =>
    <String, dynamic>{'sentences': instance.sentences};
