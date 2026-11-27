// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grammar_note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GrammarNote _$GrammarNoteFromJson(Map<String, dynamic> json) => _GrammarNote(
  pattern: json['pattern'] as String,
  explanation: json['explanation'] as String,
  exampleFromSentence: json['exampleFromSentence'] as String,
);

Map<String, dynamic> _$GrammarNoteToJson(_GrammarNote instance) =>
    <String, dynamic>{
      'pattern': instance.pattern,
      'explanation': instance.explanation,
      'exampleFromSentence': instance.exampleFromSentence,
    };
