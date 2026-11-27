// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attempt_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttemptResult {

 int? get attemptId; int? get lessonId; double? get score; int? get correct; int? get total; List<QuestionResult>? get questions; List<FillBlankResult>? get fillInBlank; DateTime? get completedAt;
/// Create a copy of AttemptResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttemptResultCopyWith<AttemptResult> get copyWith => _$AttemptResultCopyWithImpl<AttemptResult>(this as AttemptResult, _$identity);

  /// Serializes this AttemptResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttemptResult&&(identical(other.attemptId, attemptId) || other.attemptId == attemptId)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.score, score) || other.score == score)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.questions, questions)&&const DeepCollectionEquality().equals(other.fillInBlank, fillInBlank)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptId,lessonId,score,correct,total,const DeepCollectionEquality().hash(questions),const DeepCollectionEquality().hash(fillInBlank),completedAt);

@override
String toString() {
  return 'AttemptResult(attemptId: $attemptId, lessonId: $lessonId, score: $score, correct: $correct, total: $total, questions: $questions, fillInBlank: $fillInBlank, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $AttemptResultCopyWith<$Res>  {
  factory $AttemptResultCopyWith(AttemptResult value, $Res Function(AttemptResult) _then) = _$AttemptResultCopyWithImpl;
@useResult
$Res call({
 int? attemptId, int? lessonId, double? score, int? correct, int? total, List<QuestionResult>? questions, List<FillBlankResult>? fillInBlank, DateTime? completedAt
});




}
/// @nodoc
class _$AttemptResultCopyWithImpl<$Res>
    implements $AttemptResultCopyWith<$Res> {
  _$AttemptResultCopyWithImpl(this._self, this._then);

  final AttemptResult _self;
  final $Res Function(AttemptResult) _then;

/// Create a copy of AttemptResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptId = freezed,Object? lessonId = freezed,Object? score = freezed,Object? correct = freezed,Object? total = freezed,Object? questions = freezed,Object? fillInBlank = freezed,Object? completedAt = freezed,}) {
  return _then(_self.copyWith(
attemptId: freezed == attemptId ? _self.attemptId : attemptId // ignore: cast_nullable_to_non_nullable
as int?,lessonId: freezed == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as int?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,questions: freezed == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionResult>?,fillInBlank: freezed == fillInBlank ? _self.fillInBlank : fillInBlank // ignore: cast_nullable_to_non_nullable
as List<FillBlankResult>?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttemptResult].
extension AttemptResultPatterns on AttemptResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttemptResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttemptResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttemptResult value)  $default,){
final _that = this;
switch (_that) {
case _AttemptResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttemptResult value)?  $default,){
final _that = this;
switch (_that) {
case _AttemptResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? attemptId,  int? lessonId,  double? score,  int? correct,  int? total,  List<QuestionResult>? questions,  List<FillBlankResult>? fillInBlank,  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttemptResult() when $default != null:
return $default(_that.attemptId,_that.lessonId,_that.score,_that.correct,_that.total,_that.questions,_that.fillInBlank,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? attemptId,  int? lessonId,  double? score,  int? correct,  int? total,  List<QuestionResult>? questions,  List<FillBlankResult>? fillInBlank,  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _AttemptResult():
return $default(_that.attemptId,_that.lessonId,_that.score,_that.correct,_that.total,_that.questions,_that.fillInBlank,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? attemptId,  int? lessonId,  double? score,  int? correct,  int? total,  List<QuestionResult>? questions,  List<FillBlankResult>? fillInBlank,  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _AttemptResult() when $default != null:
return $default(_that.attemptId,_that.lessonId,_that.score,_that.correct,_that.total,_that.questions,_that.fillInBlank,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttemptResult implements AttemptResult {
  const _AttemptResult({this.attemptId, this.lessonId, this.score, this.correct, this.total, final  List<QuestionResult>? questions, final  List<FillBlankResult>? fillInBlank, this.completedAt}): _questions = questions,_fillInBlank = fillInBlank;
  factory _AttemptResult.fromJson(Map<String, dynamic> json) => _$AttemptResultFromJson(json);

@override final  int? attemptId;
@override final  int? lessonId;
@override final  double? score;
@override final  int? correct;
@override final  int? total;
 final  List<QuestionResult>? _questions;
@override List<QuestionResult>? get questions {
  final value = _questions;
  if (value == null) return null;
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<FillBlankResult>? _fillInBlank;
@override List<FillBlankResult>? get fillInBlank {
  final value = _fillInBlank;
  if (value == null) return null;
  if (_fillInBlank is EqualUnmodifiableListView) return _fillInBlank;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  DateTime? completedAt;

/// Create a copy of AttemptResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttemptResultCopyWith<_AttemptResult> get copyWith => __$AttemptResultCopyWithImpl<_AttemptResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttemptResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttemptResult&&(identical(other.attemptId, attemptId) || other.attemptId == attemptId)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.score, score) || other.score == score)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._questions, _questions)&&const DeepCollectionEquality().equals(other._fillInBlank, _fillInBlank)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptId,lessonId,score,correct,total,const DeepCollectionEquality().hash(_questions),const DeepCollectionEquality().hash(_fillInBlank),completedAt);

@override
String toString() {
  return 'AttemptResult(attemptId: $attemptId, lessonId: $lessonId, score: $score, correct: $correct, total: $total, questions: $questions, fillInBlank: $fillInBlank, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$AttemptResultCopyWith<$Res> implements $AttemptResultCopyWith<$Res> {
  factory _$AttemptResultCopyWith(_AttemptResult value, $Res Function(_AttemptResult) _then) = __$AttemptResultCopyWithImpl;
@override @useResult
$Res call({
 int? attemptId, int? lessonId, double? score, int? correct, int? total, List<QuestionResult>? questions, List<FillBlankResult>? fillInBlank, DateTime? completedAt
});




}
/// @nodoc
class __$AttemptResultCopyWithImpl<$Res>
    implements _$AttemptResultCopyWith<$Res> {
  __$AttemptResultCopyWithImpl(this._self, this._then);

  final _AttemptResult _self;
  final $Res Function(_AttemptResult) _then;

/// Create a copy of AttemptResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptId = freezed,Object? lessonId = freezed,Object? score = freezed,Object? correct = freezed,Object? total = freezed,Object? questions = freezed,Object? fillInBlank = freezed,Object? completedAt = freezed,}) {
  return _then(_AttemptResult(
attemptId: freezed == attemptId ? _self.attemptId : attemptId // ignore: cast_nullable_to_non_nullable
as int?,lessonId: freezed == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as int?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,questions: freezed == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionResult>?,fillInBlank: freezed == fillInBlank ? _self._fillInBlank : fillInBlank // ignore: cast_nullable_to_non_nullable
as List<FillBlankResult>?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
