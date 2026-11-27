// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'grammar_note.freezed.dart';
part 'grammar_note.g.dart';

@Freezed()
abstract class GrammarNote with _$GrammarNote {
  const factory GrammarNote({
    required String pattern,
    required String explanation,
    required String exampleFromSentence,
  }) = _GrammarNote;
  
  factory GrammarNote.fromJson(Map<String, Object?> json) => _$GrammarNoteFromJson(json);
}
