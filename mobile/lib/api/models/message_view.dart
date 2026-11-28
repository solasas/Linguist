// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'correction.dart';

part 'message_view.freezed.dart';
part 'message_view.g.dart';

@Freezed()
abstract class MessageView with _$MessageView {
  const factory MessageView({
    int? id,
    String? role,
    String? text,
    List<Correction>? corrections,
    String? followUp,
    String? translation,
    DateTime? createdAt,
  }) = _MessageView;
  
  factory MessageView.fromJson(Map<String, Object?> json) => _$MessageViewFromJson(json);
}
