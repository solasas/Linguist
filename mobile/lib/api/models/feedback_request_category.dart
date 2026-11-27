// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum FeedbackRequestCategory {
  @JsonValue('BUG')
  bug('BUG'),
  @JsonValue('IDEA')
  idea('IDEA'),
  @JsonValue('CONTENT')
  content('CONTENT'),
  @JsonValue('OTHER')
  other('OTHER'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const FeedbackRequestCategory(this.json);

  factory FeedbackRequestCategory.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<FeedbackRequestCategory> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
