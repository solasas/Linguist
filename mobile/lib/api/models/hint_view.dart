// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'hint_view.freezed.dart';
part 'hint_view.g.dart';

@Freezed()
abstract class HintView with _$HintView {
  const factory HintView({
    String? answer,
    String? translation,
  }) = _HintView;
  
  factory HintView.fromJson(Map<String, Object?> json) => _$HintViewFromJson(json);
}
