// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'source_view.freezed.dart';
part 'source_view.g.dart';

@Freezed()
abstract class SourceView with _$SourceView {
  const factory SourceView({
    int? id,
    String? name,
  }) = _SourceView;
  
  factory SourceView.fromJson(Map<String, Object?> json) => _$SourceViewFromJson(json);
}
