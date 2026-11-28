// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'simpler_view.freezed.dart';
part 'simpler_view.g.dart';

@Freezed()
abstract class SimplerView with _$SimplerView {
  const factory SimplerView({
    int? messageId,
    String? text,
    String? translation,
  }) = _SimplerView;
  
  factory SimplerView.fromJson(Map<String, Object?> json) => _$SimplerViewFromJson(json);
}
