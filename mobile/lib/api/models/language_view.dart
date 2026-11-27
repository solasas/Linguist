// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'language_view_cefr_level.dart';

part 'language_view.freezed.dart';
part 'language_view.g.dart';

@Freezed()
abstract class LanguageView with _$LanguageView {
  const factory LanguageView({
    int? id,
    String? targetLanguage,
    LanguageViewCefrLevel? cefrLevel,
    DateTime? addedAt,
  }) = _LanguageView;
  
  factory LanguageView.fromJson(Map<String, Object?> json) => _$LanguageViewFromJson(json);
}
