// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum UpdateLanguageRequestCefrLevel {
  @JsonValue('A1')
  a1('A1'),
  @JsonValue('A2')
  a2('A2'),
  @JsonValue('B1')
  b1('B1'),
  @JsonValue('B2')
  b2('B2'),
  @JsonValue('C1')
  c1('C1'),
  @JsonValue('C2')
  c2('C2'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const UpdateLanguageRequestCefrLevel(this.json);

  factory UpdateLanguageRequestCefrLevel.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<UpdateLanguageRequestCefrLevel> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
