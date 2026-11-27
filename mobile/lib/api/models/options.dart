// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'options_cefr_levels.dart';

part 'options.freezed.dart';
part 'options.g.dart';

@Freezed()
abstract class Options with _$Options {
  const factory Options({
    List<String>? explanationLanguages,
    List<String>? interfaceLanguages,
    List<String>? targetLanguages,
    List<OptionsCefrLevels>? cefrLevels,
    List<String>? interestSuggestions,
    int? minDailyGoalMinutes,
    int? maxDailyGoalMinutes,
  }) = _Options;
  
  factory Options.fromJson(Map<String, Object?> json) => _$OptionsFromJson(json);
}
