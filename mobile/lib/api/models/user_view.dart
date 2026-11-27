// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_view.freezed.dart';
part 'user_view.g.dart';

@Freezed()
abstract class UserView with _$UserView {
  const factory UserView({
    String? id,
    String? email,
    DateTime? memberSince,
  }) = _UserView;
  
  factory UserView.fromJson(Map<String, Object?> json) => _$UserViewFromJson(json);
}
