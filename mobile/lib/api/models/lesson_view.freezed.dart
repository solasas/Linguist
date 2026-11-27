// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonView {

 int? get id; int? get articleId; String? get targetLanguage; String? get cefrLevel; List<VocabItem>? get vocabulary; GrammarNote? get grammar; List<QuestionView>? get questions; List<FillBlankView>? get fillInBlank; String? get model; DateTime? get createdAt;
/// Create a copy of LessonView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonViewCopyWith<LessonView> get copyWith => _$LessonViewCopyWithImpl<LessonView>(this as LessonView, _$identity);

  /// Serializes this LessonView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonView&&(identical(other.id, id) || other.id == id)&&(identical(other.articleId, articleId) || other.articleId == articleId)&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&const DeepCollectionEquality().equals(other.vocabulary, vocabulary)&&(identical(other.grammar, grammar) || other.grammar == grammar)&&const DeepCollectionEquality().equals(other.questions, questions)&&const DeepCollectionEquality().equals(other.fillInBlank, fillInBlank)&&(identical(other.model, model) || other.model == model)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,articleId,targetLanguage,cefrLevel,const DeepCollectionEquality().hash(vocabulary),grammar,const DeepCollectionEquality().hash(questions),const DeepCollectionEquality().hash(fillInBlank),model,createdAt);

@override
String toString() {
  return 'LessonView(id: $id, articleId: $articleId, targetLanguage: $targetLanguage, cefrLevel: $cefrLevel, vocabulary: $vocabulary, grammar: $grammar, questions: $questions, fillInBlank: $fillInBlank, model: $model, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $LessonViewCopyWith<$Res>  {
  factory $LessonViewCopyWith(LessonView value, $Res Function(LessonView) _then) = _$LessonViewCopyWithImpl;
@useResult
$Res call({
 int? id, int? articleId, String? targetLanguage, String? cefrLevel, List<VocabItem>? vocabulary, GrammarNote? grammar, List<QuestionView>? questions, List<FillBlankView>? fillInBlank, String? model, DateTime? createdAt
});


$GrammarNoteCopyWith<$Res>? get grammar;

}
/// @nodoc
class _$LessonViewCopyWithImpl<$Res>
    implements $LessonViewCopyWith<$Res> {
  _$LessonViewCopyWithImpl(this._self, this._then);

  final LessonView _self;
  final $Res Function(LessonView) _then;

/// Create a copy of LessonView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? articleId = freezed,Object? targetLanguage = freezed,Object? cefrLevel = freezed,Object? vocabulary = freezed,Object? grammar = freezed,Object? questions = freezed,Object? fillInBlank = freezed,Object? model = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,articleId: freezed == articleId ? _self.articleId : articleId // ignore: cast_nullable_to_non_nullable
as int?,targetLanguage: freezed == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String?,vocabulary: freezed == vocabulary ? _self.vocabulary : vocabulary // ignore: cast_nullable_to_non_nullable
as List<VocabItem>?,grammar: freezed == grammar ? _self.grammar : grammar // ignore: cast_nullable_to_non_nullable
as GrammarNote?,questions: freezed == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionView>?,fillInBlank: freezed == fillInBlank ? _self.fillInBlank : fillInBlank // ignore: cast_nullable_to_non_nullable
as List<FillBlankView>?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of LessonView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrammarNoteCopyWith<$Res>? get grammar {
    if (_self.grammar == null) {
    return null;
  }

  return $GrammarNoteCopyWith<$Res>(_self.grammar!, (value) {
    return _then(_self.copyWith(grammar: value));
  });
}
}


/// Adds pattern-matching-related methods to [LessonView].
extension LessonViewPatterns on LessonView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonView value)  $default,){
final _that = this;
switch (_that) {
case _LessonView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonView value)?  $default,){
final _that = this;
switch (_that) {
case _LessonView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int? articleId,  String? targetLanguage,  String? cefrLevel,  List<VocabItem>? vocabulary,  GrammarNote? grammar,  List<QuestionView>? questions,  List<FillBlankView>? fillInBlank,  String? model,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonView() when $default != null:
return $default(_that.id,_that.articleId,_that.targetLanguage,_that.cefrLevel,_that.vocabulary,_that.grammar,_that.questions,_that.fillInBlank,_that.model,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int? articleId,  String? targetLanguage,  String? cefrLevel,  List<VocabItem>? vocabulary,  GrammarNote? grammar,  List<QuestionView>? questions,  List<FillBlankView>? fillInBlank,  String? model,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _LessonView():
return $default(_that.id,_that.articleId,_that.targetLanguage,_that.cefrLevel,_that.vocabulary,_that.grammar,_that.questions,_that.fillInBlank,_that.model,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int? articleId,  String? targetLanguage,  String? cefrLevel,  List<VocabItem>? vocabulary,  GrammarNote? grammar,  List<QuestionView>? questions,  List<FillBlankView>? fillInBlank,  String? model,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LessonView() when $default != null:
return $default(_that.id,_that.articleId,_that.targetLanguage,_that.cefrLevel,_that.vocabulary,_that.grammar,_that.questions,_that.fillInBlank,_that.model,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonView implements LessonView {
  const _LessonView({this.id, this.articleId, this.targetLanguage, this.cefrLevel, final  List<VocabItem>? vocabulary, this.grammar, final  List<QuestionView>? questions, final  List<FillBlankView>? fillInBlank, this.model, this.createdAt}): _vocabulary = vocabulary,_questions = questions,_fillInBlank = fillInBlank;
  factory _LessonView.fromJson(Map<String, dynamic> json) => _$LessonViewFromJson(json);

@override final  int? id;
@override final  int? articleId;
@override final  String? targetLanguage;
@override final  String? cefrLevel;
 final  List<VocabItem>? _vocabulary;
@override List<VocabItem>? get vocabulary {
  final value = _vocabulary;
  if (value == null) return null;
  if (_vocabulary is EqualUnmodifiableListView) return _vocabulary;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  GrammarNote? grammar;
 final  List<QuestionView>? _questions;
@override List<QuestionView>? get questions {
  final value = _questions;
  if (value == null) return null;
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<FillBlankView>? _fillInBlank;
@override List<FillBlankView>? get fillInBlank {
  final value = _fillInBlank;
  if (value == null) return null;
  if (_fillInBlank is EqualUnmodifiableListView) return _fillInBlank;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? model;
@override final  DateTime? createdAt;

/// Create a copy of LessonView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonViewCopyWith<_LessonView> get copyWith => __$LessonViewCopyWithImpl<_LessonView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonView&&(identical(other.id, id) || other.id == id)&&(identical(other.articleId, articleId) || other.articleId == articleId)&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&const DeepCollectionEquality().equals(other._vocabulary, _vocabulary)&&(identical(other.grammar, grammar) || other.grammar == grammar)&&const DeepCollectionEquality().equals(other._questions, _questions)&&const DeepCollectionEquality().equals(other._fillInBlank, _fillInBlank)&&(identical(other.model, model) || other.model == model)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,articleId,targetLanguage,cefrLevel,const DeepCollectionEquality().hash(_vocabulary),grammar,const DeepCollectionEquality().hash(_questions),const DeepCollectionEquality().hash(_fillInBlank),model,createdAt);

@override
String toString() {
  return 'LessonView(id: $id, articleId: $articleId, targetLanguage: $targetLanguage, cefrLevel: $cefrLevel, vocabulary: $vocabulary, grammar: $grammar, questions: $questions, fillInBlank: $fillInBlank, model: $model, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$LessonViewCopyWith<$Res> implements $LessonViewCopyWith<$Res> {
  factory _$LessonViewCopyWith(_LessonView value, $Res Function(_LessonView) _then) = __$LessonViewCopyWithImpl;
@override @useResult
$Res call({
 int? id, int? articleId, String? targetLanguage, String? cefrLevel, List<VocabItem>? vocabulary, GrammarNote? grammar, List<QuestionView>? questions, List<FillBlankView>? fillInBlank, String? model, DateTime? createdAt
});


@override $GrammarNoteCopyWith<$Res>? get grammar;

}
/// @nodoc
class __$LessonViewCopyWithImpl<$Res>
    implements _$LessonViewCopyWith<$Res> {
  __$LessonViewCopyWithImpl(this._self, this._then);

  final _LessonView _self;
  final $Res Function(_LessonView) _then;

/// Create a copy of LessonView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? articleId = freezed,Object? targetLanguage = freezed,Object? cefrLevel = freezed,Object? vocabulary = freezed,Object? grammar = freezed,Object? questions = freezed,Object? fillInBlank = freezed,Object? model = freezed,Object? createdAt = freezed,}) {
  return _then(_LessonView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,articleId: freezed == articleId ? _self.articleId : articleId // ignore: cast_nullable_to_non_nullable
as int?,targetLanguage: freezed == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String?,vocabulary: freezed == vocabulary ? _self._vocabulary : vocabulary // ignore: cast_nullable_to_non_nullable
as List<VocabItem>?,grammar: freezed == grammar ? _self.grammar : grammar // ignore: cast_nullable_to_non_nullable
as GrammarNote?,questions: freezed == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionView>?,fillInBlank: freezed == fillInBlank ? _self._fillInBlank : fillInBlank // ignore: cast_nullable_to_non_nullable
as List<FillBlankView>?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of LessonView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrammarNoteCopyWith<$Res>? get grammar {
    if (_self.grammar == null) {
    return null;
  }

  return $GrammarNoteCopyWith<$Res>(_self.grammar!, (value) {
    return _then(_self.copyWith(grammar: value));
  });
}
}

// dart format on
