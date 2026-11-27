// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turn_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TurnResult _$TurnResultFromJson(Map<String, dynamic> json) => _TurnResult(
  learner: json['learner'] == null
      ? null
      : MessageView.fromJson(json['learner'] as Map<String, dynamic>),
  tutor: json['tutor'] == null
      ? null
      : MessageView.fromJson(json['tutor'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TurnResultToJson(_TurnResult instance) =>
    <String, dynamic>{'learner': instance.learner, 'tutor': instance.tutor};
