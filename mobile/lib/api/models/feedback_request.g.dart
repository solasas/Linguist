// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedbackRequest _$FeedbackRequestFromJson(Map<String, dynamic> json) =>
    _FeedbackRequest(
      category: FeedbackRequestCategory.fromJson(json['category'] as String),
      message: json['message'] as String,
      screen: json['screen'] as String?,
      appVersion: json['appVersion'] as String?,
      platform: json['platform'] as String?,
    );

Map<String, dynamic> _$FeedbackRequestToJson(_FeedbackRequest instance) =>
    <String, dynamic>{
      'category': _$FeedbackRequestCategoryEnumMap[instance.category]!,
      'message': instance.message,
      'screen': instance.screen,
      'appVersion': instance.appVersion,
      'platform': instance.platform,
    };

const _$FeedbackRequestCategoryEnumMap = {
  FeedbackRequestCategory.bug: 'BUG',
  FeedbackRequestCategory.idea: 'IDEA',
  FeedbackRequestCategory.content: 'CONTENT',
  FeedbackRequestCategory.other: 'OTHER',
  FeedbackRequestCategory.$unknown: r'$unknown',
};
