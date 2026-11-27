// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_view.freezed.dart';
part 'session_view.g.dart';

@Freezed()
abstract class SessionView with _$SessionView {
  const factory SessionView({
    int? id,
    String? kind,
    DateTime? startedAt,
    DateTime? endedAt,
  }) = _SessionView;
  
  factory SessionView.fromJson(Map<String, Object?> json) => _$SessionViewFromJson(json);
}
