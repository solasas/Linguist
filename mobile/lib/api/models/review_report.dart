// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'note_count.dart';
import 'operation_stats.dart';

part 'review_report.freezed.dart';
part 'review_report.g.dart';

@Freezed()
abstract class ReviewReport with _$ReviewReport {
  const factory ReviewReport({
    int? rows,
    int? reviewed,
    int? unreviewed,
    double? errorRate,
    List<OperationStats>? operations,
    List<NoteCount>? commonNotes,
    List<String>? invalidRows,
  }) = _ReviewReport;
  
  factory ReviewReport.fromJson(Map<String, Object?> json) => _$ReviewReportFromJson(json);
}
