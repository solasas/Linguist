// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_summary.freezed.dart';
part 'article_summary.g.dart';

@Freezed()
abstract class ArticleSummary with _$ArticleSummary {
  const factory ArticleSummary({
    required String summary,
    required String simplifiedVersion,
  }) = _ArticleSummary;
  
  factory ArticleSummary.fromJson(Map<String, Object?> json) => _$ArticleSummaryFromJson(json);
}
