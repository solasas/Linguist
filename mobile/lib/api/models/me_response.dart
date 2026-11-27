// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'language_view.dart';
import 'profile_view.dart';
import 'user_view.dart';

part 'me_response.freezed.dart';
part 'me_response.g.dart';

@Freezed()
abstract class MeResponse with _$MeResponse {
  const factory MeResponse({
    UserView? user,
    ProfileView? profile,
    List<LanguageView>? languages,
  }) = _MeResponse;
  
  factory MeResponse.fromJson(Map<String, Object?> json) => _$MeResponseFromJson(json);
}
