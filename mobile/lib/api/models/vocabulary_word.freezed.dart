// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocabulary_word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabularyWord {

 int? get id; int? get vocabularyItemId; String? get language; String? get lemma; String? get partOfSpeech; String? get surfaceForm; int? get sourceContentItemId; String? get sourceTitle; int? get sentenceId; String? get sentence; WordMeaning? get meaning; String? get meaningText; double? get ease; int? get intervalDays; int? get repetitions; DateTime? get dueAt; DateTime? get lastReviewedAt; bool? get due; DateTime? get savedAt; NextReview? get nextReview;
/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabularyWordCopyWith<VocabularyWord> get copyWith => _$VocabularyWordCopyWithImpl<VocabularyWord>(this as VocabularyWord, _$identity);

  /// Serializes this VocabularyWord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabularyWord&&(identical(other.id, id) || other.id == id)&&(identical(other.vocabularyItemId, vocabularyItemId) || other.vocabularyItemId == vocabularyItemId)&&(identical(other.language, language) || other.language == language)&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.partOfSpeech, partOfSpeech) || other.partOfSpeech == partOfSpeech)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm)&&(identical(other.sourceContentItemId, sourceContentItemId) || other.sourceContentItemId == sourceContentItemId)&&(identical(other.sourceTitle, sourceTitle) || other.sourceTitle == sourceTitle)&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.sentence, sentence) || other.sentence == sentence)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.meaningText, meaningText) || other.meaningText == meaningText)&&(identical(other.ease, ease) || other.ease == ease)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt)&&(identical(other.due, due) || other.due == due)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&(identical(other.nextReview, nextReview) || other.nextReview == nextReview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,vocabularyItemId,language,lemma,partOfSpeech,surfaceForm,sourceContentItemId,sourceTitle,sentenceId,sentence,meaning,meaningText,ease,intervalDays,repetitions,dueAt,lastReviewedAt,due,savedAt,nextReview]);

@override
String toString() {
  return 'VocabularyWord(id: $id, vocabularyItemId: $vocabularyItemId, language: $language, lemma: $lemma, partOfSpeech: $partOfSpeech, surfaceForm: $surfaceForm, sourceContentItemId: $sourceContentItemId, sourceTitle: $sourceTitle, sentenceId: $sentenceId, sentence: $sentence, meaning: $meaning, meaningText: $meaningText, ease: $ease, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt, lastReviewedAt: $lastReviewedAt, due: $due, savedAt: $savedAt, nextReview: $nextReview)';
}


}

/// @nodoc
abstract mixin class $VocabularyWordCopyWith<$Res>  {
  factory $VocabularyWordCopyWith(VocabularyWord value, $Res Function(VocabularyWord) _then) = _$VocabularyWordCopyWithImpl;
@useResult
$Res call({
 int? id, int? vocabularyItemId, String? language, String? lemma, String? partOfSpeech, String? surfaceForm, int? sourceContentItemId, String? sourceTitle, int? sentenceId, String? sentence, WordMeaning? meaning, String? meaningText, double? ease, int? intervalDays, int? repetitions, DateTime? dueAt, DateTime? lastReviewedAt, bool? due, DateTime? savedAt, NextReview? nextReview
});


$WordMeaningCopyWith<$Res>? get meaning;$NextReviewCopyWith<$Res>? get nextReview;

}
/// @nodoc
class _$VocabularyWordCopyWithImpl<$Res>
    implements $VocabularyWordCopyWith<$Res> {
  _$VocabularyWordCopyWithImpl(this._self, this._then);

  final VocabularyWord _self;
  final $Res Function(VocabularyWord) _then;

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? vocabularyItemId = freezed,Object? language = freezed,Object? lemma = freezed,Object? partOfSpeech = freezed,Object? surfaceForm = freezed,Object? sourceContentItemId = freezed,Object? sourceTitle = freezed,Object? sentenceId = freezed,Object? sentence = freezed,Object? meaning = freezed,Object? meaningText = freezed,Object? ease = freezed,Object? intervalDays = freezed,Object? repetitions = freezed,Object? dueAt = freezed,Object? lastReviewedAt = freezed,Object? due = freezed,Object? savedAt = freezed,Object? nextReview = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,vocabularyItemId: freezed == vocabularyItemId ? _self.vocabularyItemId : vocabularyItemId // ignore: cast_nullable_to_non_nullable
as int?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,lemma: freezed == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String?,partOfSpeech: freezed == partOfSpeech ? _self.partOfSpeech : partOfSpeech // ignore: cast_nullable_to_non_nullable
as String?,surfaceForm: freezed == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String?,sourceContentItemId: freezed == sourceContentItemId ? _self.sourceContentItemId : sourceContentItemId // ignore: cast_nullable_to_non_nullable
as int?,sourceTitle: freezed == sourceTitle ? _self.sourceTitle : sourceTitle // ignore: cast_nullable_to_non_nullable
as String?,sentenceId: freezed == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int?,sentence: freezed == sentence ? _self.sentence : sentence // ignore: cast_nullable_to_non_nullable
as String?,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as WordMeaning?,meaningText: freezed == meaningText ? _self.meaningText : meaningText // ignore: cast_nullable_to_non_nullable
as String?,ease: freezed == ease ? _self.ease : ease // ignore: cast_nullable_to_non_nullable
as double?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,repetitions: freezed == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int?,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as bool?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextReview: freezed == nextReview ? _self.nextReview : nextReview // ignore: cast_nullable_to_non_nullable
as NextReview?,
  ));
}
/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WordMeaningCopyWith<$Res>? get meaning {
    if (_self.meaning == null) {
    return null;
  }

  return $WordMeaningCopyWith<$Res>(_self.meaning!, (value) {
    return _then(_self.copyWith(meaning: value));
  });
}/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NextReviewCopyWith<$Res>? get nextReview {
    if (_self.nextReview == null) {
    return null;
  }

  return $NextReviewCopyWith<$Res>(_self.nextReview!, (value) {
    return _then(_self.copyWith(nextReview: value));
  });
}
}


/// Adds pattern-matching-related methods to [VocabularyWord].
extension VocabularyWordPatterns on VocabularyWord {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabularyWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabularyWord value)  $default,){
final _that = this;
switch (_that) {
case _VocabularyWord():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabularyWord value)?  $default,){
final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int? vocabularyItemId,  String? language,  String? lemma,  String? partOfSpeech,  String? surfaceForm,  int? sourceContentItemId,  String? sourceTitle,  int? sentenceId,  String? sentence,  WordMeaning? meaning,  String? meaningText,  double? ease,  int? intervalDays,  int? repetitions,  DateTime? dueAt,  DateTime? lastReviewedAt,  bool? due,  DateTime? savedAt,  NextReview? nextReview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
return $default(_that.id,_that.vocabularyItemId,_that.language,_that.lemma,_that.partOfSpeech,_that.surfaceForm,_that.sourceContentItemId,_that.sourceTitle,_that.sentenceId,_that.sentence,_that.meaning,_that.meaningText,_that.ease,_that.intervalDays,_that.repetitions,_that.dueAt,_that.lastReviewedAt,_that.due,_that.savedAt,_that.nextReview);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int? vocabularyItemId,  String? language,  String? lemma,  String? partOfSpeech,  String? surfaceForm,  int? sourceContentItemId,  String? sourceTitle,  int? sentenceId,  String? sentence,  WordMeaning? meaning,  String? meaningText,  double? ease,  int? intervalDays,  int? repetitions,  DateTime? dueAt,  DateTime? lastReviewedAt,  bool? due,  DateTime? savedAt,  NextReview? nextReview)  $default,) {final _that = this;
switch (_that) {
case _VocabularyWord():
return $default(_that.id,_that.vocabularyItemId,_that.language,_that.lemma,_that.partOfSpeech,_that.surfaceForm,_that.sourceContentItemId,_that.sourceTitle,_that.sentenceId,_that.sentence,_that.meaning,_that.meaningText,_that.ease,_that.intervalDays,_that.repetitions,_that.dueAt,_that.lastReviewedAt,_that.due,_that.savedAt,_that.nextReview);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int? vocabularyItemId,  String? language,  String? lemma,  String? partOfSpeech,  String? surfaceForm,  int? sourceContentItemId,  String? sourceTitle,  int? sentenceId,  String? sentence,  WordMeaning? meaning,  String? meaningText,  double? ease,  int? intervalDays,  int? repetitions,  DateTime? dueAt,  DateTime? lastReviewedAt,  bool? due,  DateTime? savedAt,  NextReview? nextReview)?  $default,) {final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
return $default(_that.id,_that.vocabularyItemId,_that.language,_that.lemma,_that.partOfSpeech,_that.surfaceForm,_that.sourceContentItemId,_that.sourceTitle,_that.sentenceId,_that.sentence,_that.meaning,_that.meaningText,_that.ease,_that.intervalDays,_that.repetitions,_that.dueAt,_that.lastReviewedAt,_that.due,_that.savedAt,_that.nextReview);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VocabularyWord implements VocabularyWord {
  const _VocabularyWord({this.id, this.vocabularyItemId, this.language, this.lemma, this.partOfSpeech, this.surfaceForm, this.sourceContentItemId, this.sourceTitle, this.sentenceId, this.sentence, this.meaning, this.meaningText, this.ease, this.intervalDays, this.repetitions, this.dueAt, this.lastReviewedAt, this.due, this.savedAt, this.nextReview});
  factory _VocabularyWord.fromJson(Map<String, dynamic> json) => _$VocabularyWordFromJson(json);

@override final  int? id;
@override final  int? vocabularyItemId;
@override final  String? language;
@override final  String? lemma;
@override final  String? partOfSpeech;
@override final  String? surfaceForm;
@override final  int? sourceContentItemId;
@override final  String? sourceTitle;
@override final  int? sentenceId;
@override final  String? sentence;
@override final  WordMeaning? meaning;
@override final  String? meaningText;
@override final  double? ease;
@override final  int? intervalDays;
@override final  int? repetitions;
@override final  DateTime? dueAt;
@override final  DateTime? lastReviewedAt;
@override final  bool? due;
@override final  DateTime? savedAt;
@override final  NextReview? nextReview;

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabularyWordCopyWith<_VocabularyWord> get copyWith => __$VocabularyWordCopyWithImpl<_VocabularyWord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VocabularyWordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabularyWord&&(identical(other.id, id) || other.id == id)&&(identical(other.vocabularyItemId, vocabularyItemId) || other.vocabularyItemId == vocabularyItemId)&&(identical(other.language, language) || other.language == language)&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.partOfSpeech, partOfSpeech) || other.partOfSpeech == partOfSpeech)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm)&&(identical(other.sourceContentItemId, sourceContentItemId) || other.sourceContentItemId == sourceContentItemId)&&(identical(other.sourceTitle, sourceTitle) || other.sourceTitle == sourceTitle)&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.sentence, sentence) || other.sentence == sentence)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.meaningText, meaningText) || other.meaningText == meaningText)&&(identical(other.ease, ease) || other.ease == ease)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt)&&(identical(other.due, due) || other.due == due)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&(identical(other.nextReview, nextReview) || other.nextReview == nextReview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,vocabularyItemId,language,lemma,partOfSpeech,surfaceForm,sourceContentItemId,sourceTitle,sentenceId,sentence,meaning,meaningText,ease,intervalDays,repetitions,dueAt,lastReviewedAt,due,savedAt,nextReview]);

@override
String toString() {
  return 'VocabularyWord(id: $id, vocabularyItemId: $vocabularyItemId, language: $language, lemma: $lemma, partOfSpeech: $partOfSpeech, surfaceForm: $surfaceForm, sourceContentItemId: $sourceContentItemId, sourceTitle: $sourceTitle, sentenceId: $sentenceId, sentence: $sentence, meaning: $meaning, meaningText: $meaningText, ease: $ease, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt, lastReviewedAt: $lastReviewedAt, due: $due, savedAt: $savedAt, nextReview: $nextReview)';
}


}

/// @nodoc
abstract mixin class _$VocabularyWordCopyWith<$Res> implements $VocabularyWordCopyWith<$Res> {
  factory _$VocabularyWordCopyWith(_VocabularyWord value, $Res Function(_VocabularyWord) _then) = __$VocabularyWordCopyWithImpl;
@override @useResult
$Res call({
 int? id, int? vocabularyItemId, String? language, String? lemma, String? partOfSpeech, String? surfaceForm, int? sourceContentItemId, String? sourceTitle, int? sentenceId, String? sentence, WordMeaning? meaning, String? meaningText, double? ease, int? intervalDays, int? repetitions, DateTime? dueAt, DateTime? lastReviewedAt, bool? due, DateTime? savedAt, NextReview? nextReview
});


@override $WordMeaningCopyWith<$Res>? get meaning;@override $NextReviewCopyWith<$Res>? get nextReview;

}
/// @nodoc
class __$VocabularyWordCopyWithImpl<$Res>
    implements _$VocabularyWordCopyWith<$Res> {
  __$VocabularyWordCopyWithImpl(this._self, this._then);

  final _VocabularyWord _self;
  final $Res Function(_VocabularyWord) _then;

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? vocabularyItemId = freezed,Object? language = freezed,Object? lemma = freezed,Object? partOfSpeech = freezed,Object? surfaceForm = freezed,Object? sourceContentItemId = freezed,Object? sourceTitle = freezed,Object? sentenceId = freezed,Object? sentence = freezed,Object? meaning = freezed,Object? meaningText = freezed,Object? ease = freezed,Object? intervalDays = freezed,Object? repetitions = freezed,Object? dueAt = freezed,Object? lastReviewedAt = freezed,Object? due = freezed,Object? savedAt = freezed,Object? nextReview = freezed,}) {
  return _then(_VocabularyWord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,vocabularyItemId: freezed == vocabularyItemId ? _self.vocabularyItemId : vocabularyItemId // ignore: cast_nullable_to_non_nullable
as int?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,lemma: freezed == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String?,partOfSpeech: freezed == partOfSpeech ? _self.partOfSpeech : partOfSpeech // ignore: cast_nullable_to_non_nullable
as String?,surfaceForm: freezed == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String?,sourceContentItemId: freezed == sourceContentItemId ? _self.sourceContentItemId : sourceContentItemId // ignore: cast_nullable_to_non_nullable
as int?,sourceTitle: freezed == sourceTitle ? _self.sourceTitle : sourceTitle // ignore: cast_nullable_to_non_nullable
as String?,sentenceId: freezed == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int?,sentence: freezed == sentence ? _self.sentence : sentence // ignore: cast_nullable_to_non_nullable
as String?,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as WordMeaning?,meaningText: freezed == meaningText ? _self.meaningText : meaningText // ignore: cast_nullable_to_non_nullable
as String?,ease: freezed == ease ? _self.ease : ease // ignore: cast_nullable_to_non_nullable
as double?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,repetitions: freezed == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int?,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as bool?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextReview: freezed == nextReview ? _self.nextReview : nextReview // ignore: cast_nullable_to_non_nullable
as NextReview?,
  ));
}

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WordMeaningCopyWith<$Res>? get meaning {
    if (_self.meaning == null) {
    return null;
  }

  return $WordMeaningCopyWith<$Res>(_self.meaning!, (value) {
    return _then(_self.copyWith(meaning: value));
  });
}/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NextReviewCopyWith<$Res>? get nextReview {
    if (_self.nextReview == null) {
    return null;
  }

  return $NextReviewCopyWith<$Res>(_self.nextReview!, (value) {
    return _then(_self.copyWith(nextReview: value));
  });
}
}

// dart format on
