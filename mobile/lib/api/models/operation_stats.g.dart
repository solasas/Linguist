// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operation_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OperationStats _$OperationStatsFromJson(Map<String, dynamic> json) =>
    _OperationStats(
      operation: json['operation'] as String?,
      reviewed: (json['reviewed'] as num?)?.toInt(),
      incorrect: (json['incorrect'] as num?)?.toInt(),
      errorRate: (json['errorRate'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$OperationStatsToJson(_OperationStats instance) =>
    <String, dynamic>{
      'operation': instance.operation,
      'reviewed': instance.reviewed,
      'incorrect': instance.incorrect,
      'errorRate': instance.errorRate,
    };
