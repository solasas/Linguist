// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'fill_blank_view.freezed.dart';
part 'fill_blank_view.g.dart';

@Freezed()
abstract class FillBlankView with _$FillBlankView {
  const factory FillBlankView({
    int? index,
    String? sentenceWithBlank,
    String? hint,
  }) = _FillBlankView;
  
  factory FillBlankView.fromJson(Map<String, Object?> json) => _$FillBlankViewFromJson(json);
}
