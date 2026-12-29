// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_view.freezed.dart';
part 'profile_view.g.dart';

@Freezed()
abstract class ProfileView with _$ProfileView {
  const factory ProfileView({
    String? explanationLanguage,
    String? interfaceLanguage,
    List<String>? interests,
    int? dailyGoalMinutes,
    bool? personalized,
    String? displayName,
    bool? shareTaps,
  }) = _ProfileView;
  
  factory ProfileView.fromJson(Map<String, Object?> json) => _$ProfileViewFromJson(json);
}
