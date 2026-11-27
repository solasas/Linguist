// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_session_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StartSessionRequest _$StartSessionRequestFromJson(Map<String, dynamic> json) =>
    _StartSessionRequest(
      kind: StartSessionRequestKind.fromJson(json['kind'] as String),
    );

Map<String, dynamic> _$StartSessionRequestToJson(
  _StartSessionRequest instance,
) => <String, dynamic>{
  'kind': _$StartSessionRequestKindEnumMap[instance.kind]!,
};

const _$StartSessionRequestKindEnumMap = {
  StartSessionRequestKind.reading: 'READING',
  StartSessionRequestKind.lesson: 'LESSON',
  StartSessionRequestKind.review: 'REVIEW',
  StartSessionRequestKind.chat: 'CHAT',
  StartSessionRequestKind.$unknown: r'$unknown',
};
