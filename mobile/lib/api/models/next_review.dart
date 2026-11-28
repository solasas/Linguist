// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'next_review.freezed.dart';
part 'next_review.g.dart';

@Freezed()
abstract class NextReview with _$NextReview {
  const factory NextReview({
    int? againDays,
    int? hardDays,
    int? goodDays,
    int? easyDays,
  }) = _NextReview;
  
  factory NextReview.fromJson(Map<String, Object?> json) => _$NextReviewFromJson(json);
}
