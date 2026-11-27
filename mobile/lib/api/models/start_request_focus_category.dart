// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum StartRequestFocusCategory {
  @JsonValue('GRAMMAR')
  grammar('GRAMMAR'),
  @JsonValue('VOCABULARY')
  vocabulary('VOCABULARY'),
  @JsonValue('SPELLING')
  spelling('SPELLING'),
  @JsonValue('WORD_ORDER')
  wordOrder('WORD_ORDER'),
  @JsonValue('GENDER')
  gender('GENDER'),
  @JsonValue('CONJUGATION')
  conjugation('CONJUGATION'),
  @JsonValue('PREPOSITION')
  preposition('PREPOSITION'),
  @JsonValue('PUNCTUATION')
  punctuation('PUNCTUATION'),
  @JsonValue('OTHER')
  other('OTHER'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const StartRequestFocusCategory(this.json);

  factory StartRequestFocusCategory.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<StartRequestFocusCategory> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
