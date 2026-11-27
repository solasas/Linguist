// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewReport _$ReviewReportFromJson(Map<String, dynamic> json) =>
    _ReviewReport(
      rows: (json['rows'] as num?)?.toInt(),
      reviewed: (json['reviewed'] as num?)?.toInt(),
      unreviewed: (json['unreviewed'] as num?)?.toInt(),
      errorRate: (json['errorRate'] as num?)?.toDouble(),
      operations: (json['operations'] as List<dynamic>?)
          ?.map((e) => OperationStats.fromJson(e as Map<String, dynamic>))
          .toList(),
      commonNotes: (json['commonNotes'] as List<dynamic>?)
          ?.map((e) => NoteCount.fromJson(e as Map<String, dynamic>))
          .toList(),
      invalidRows: (json['invalidRows'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ReviewReportToJson(_ReviewReport instance) =>
    <String, dynamic>{
      'rows': instance.rows,
      'reviewed': instance.reviewed,
      'unreviewed': instance.unreviewed,
      'errorRate': instance.errorRate,
      'operations': instance.operations,
      'commonNotes': instance.commonNotes,
      'invalidRows': instance.invalidRows,
    };
