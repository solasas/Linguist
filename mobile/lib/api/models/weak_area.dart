// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'weak_area.freezed.dart';
part 'weak_area.g.dart';

@Freezed()
abstract class WeakArea with _$WeakArea {
  const factory WeakArea({
    String? category,
    int? count,
  }) = _WeakArea;
  
  factory WeakArea.fromJson(Map<String, Object?> json) => _$WeakAreaFromJson(json);
}
