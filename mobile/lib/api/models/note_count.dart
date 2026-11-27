// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_count.freezed.dart';
part 'note_count.g.dart';

@Freezed()
abstract class NoteCount with _$NoteCount {
  const factory NoteCount({
    String? note,
    int? count,
  }) = _NoteCount;
  
  factory NoteCount.fromJson(Map<String, Object?> json) => _$NoteCountFromJson(json);
}
