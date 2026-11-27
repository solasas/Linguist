// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'message_view.dart';

part 'conversation_view.freezed.dart';
part 'conversation_view.g.dart';

@Freezed()
abstract class ConversationView with _$ConversationView {
  const factory ConversationView({
    int? id,
    int? contentItemId,
    String? articleTitle,
    String? focusCategory,
    String? targetLanguage,
    String? cefrLevel,
    DateTime? createdAt,
    List<MessageView>? messages,
  }) = _ConversationView;
  
  factory ConversationView.fromJson(Map<String, Object?> json) => _$ConversationViewFromJson(json);
}
