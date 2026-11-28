// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocabulary_word.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VocabularyWord _$VocabularyWordFromJson(Map<String, dynamic> json) =>
    _VocabularyWord(
      id: (json['id'] as num?)?.toInt(),
      vocabularyItemId: (json['vocabularyItemId'] as num?)?.toInt(),
      language: json['language'] as String?,
      lemma: json['lemma'] as String?,
      partOfSpeech: json['partOfSpeech'] as String?,
      surfaceForm: json['surfaceForm'] as String?,
      sourceContentItemId: (json['sourceContentItemId'] as num?)?.toInt(),
      sourceTitle: json['sourceTitle'] as String?,
      sentenceId: (json['sentenceId'] as num?)?.toInt(),
      sentence: json['sentence'] as String?,
      meaning: json['meaning'] == null
          ? null
          : WordMeaning.fromJson(json['meaning'] as Map<String, dynamic>),
      meaningText: json['meaningText'] as String?,
      ease: (json['ease'] as num?)?.toDouble(),
      intervalDays: (json['intervalDays'] as num?)?.toInt(),
      repetitions: (json['repetitions'] as num?)?.toInt(),
      dueAt: json['dueAt'] == null
          ? null
          : DateTime.parse(json['dueAt'] as String),
      lastReviewedAt: json['lastReviewedAt'] == null
          ? null
          : DateTime.parse(json['lastReviewedAt'] as String),
      due: json['due'] as bool?,
      savedAt: json['savedAt'] == null
          ? null
          : DateTime.parse(json['savedAt'] as String),
      nextReview: json['nextReview'] == null
          ? null
          : NextReview.fromJson(json['nextReview'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VocabularyWordToJson(_VocabularyWord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vocabularyItemId': instance.vocabularyItemId,
      'language': instance.language,
      'lemma': instance.lemma,
      'partOfSpeech': instance.partOfSpeech,
      'surfaceForm': instance.surfaceForm,
      'sourceContentItemId': instance.sourceContentItemId,
      'sourceTitle': instance.sourceTitle,
      'sentenceId': instance.sentenceId,
      'sentence': instance.sentence,
      'meaning': instance.meaning,
      'meaningText': instance.meaningText,
      'ease': instance.ease,
      'intervalDays': instance.intervalDays,
      'repetitions': instance.repetitions,
      'dueAt': instance.dueAt?.toIso8601String(),
      'lastReviewedAt': instance.lastReviewedAt?.toIso8601String(),
      'due': instance.due,
      'savedAt': instance.savedAt?.toIso8601String(),
      'nextReview': instance.nextReview,
    };
