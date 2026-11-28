// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionResult {

 int? get index; int? get chosenIndex; int? get correctIndex; bool? get correct; String? get explanation; String? get evidence;
/// Create a copy of QuestionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionResultCopyWith<QuestionResult> get copyWith => _$QuestionResultCopyWithImpl<QuestionResult>(this as QuestionResult, _$identity);

  /// Serializes this QuestionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionResult&&(identical(other.index, index) || other.index == index)&&(identical(other.chosenIndex, chosenIndex) || other.chosenIndex == chosenIndex)&&(identical(other.correctIndex, correctIndex) || other.correctIndex == correctIndex)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,chosenIndex,correctIndex,correct,explanation,evidence);

@override
String toString() {
  return 'QuestionResult(index: $index, chosenIndex: $chosenIndex, correctIndex: $correctIndex, correct: $correct, explanation: $explanation, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class $QuestionResultCopyWith<$Res>  {
  factory $QuestionResultCopyWith(QuestionResult value, $Res Function(QuestionResult) _then) = _$QuestionResultCopyWithImpl;
@useResult
$Res call({
 int? index, int? chosenIndex, int? correctIndex, bool? correct, String? explanation, String? evidence
});




}
/// @nodoc
class _$QuestionResultCopyWithImpl<$Res>
    implements $QuestionResultCopyWith<$Res> {
  _$QuestionResultCopyWithImpl(this._self, this._then);

  final QuestionResult _self;
  final $Res Function(QuestionResult) _then;

/// Create a copy of QuestionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = freezed,Object? chosenIndex = freezed,Object? correctIndex = freezed,Object? correct = freezed,Object? explanation = freezed,Object? evidence = freezed,}) {
  return _then(_self.copyWith(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,chosenIndex: freezed == chosenIndex ? _self.chosenIndex : chosenIndex // ignore: cast_nullable_to_non_nullable
as int?,correctIndex: freezed == correctIndex ? _self.correctIndex : correctIndex // ignore: cast_nullable_to_non_nullable
as int?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionResult].
extension QuestionResultPatterns on QuestionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionResult value)  $default,){
final _that = this;
switch (_that) {
case _QuestionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionResult value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? index,  int? chosenIndex,  int? correctIndex,  bool? correct,  String? explanation,  String? evidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionResult() when $default != null:
return $default(_that.index,_that.chosenIndex,_that.correctIndex,_that.correct,_that.explanation,_that.evidence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? index,  int? chosenIndex,  int? correctIndex,  bool? correct,  String? explanation,  String? evidence)  $default,) {final _that = this;
switch (_that) {
case _QuestionResult():
return $default(_that.index,_that.chosenIndex,_that.correctIndex,_that.correct,_that.explanation,_that.evidence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? index,  int? chosenIndex,  int? correctIndex,  bool? correct,  String? explanation,  String? evidence)?  $default,) {final _that = this;
switch (_that) {
case _QuestionResult() when $default != null:
return $default(_that.index,_that.chosenIndex,_that.correctIndex,_that.correct,_that.explanation,_that.evidence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionResult implements QuestionResult {
  const _QuestionResult({this.index, this.chosenIndex, this.correctIndex, this.correct, this.explanation, this.evidence});
  factory _QuestionResult.fromJson(Map<String, dynamic> json) => _$QuestionResultFromJson(json);

@override final  int? index;
@override final  int? chosenIndex;
@override final  int? correctIndex;
@override final  bool? correct;
@override final  String? explanation;
@override final  String? evidence;

/// Create a copy of QuestionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionResultCopyWith<_QuestionResult> get copyWith => __$QuestionResultCopyWithImpl<_QuestionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionResult&&(identical(other.index, index) || other.index == index)&&(identical(other.chosenIndex, chosenIndex) || other.chosenIndex == chosenIndex)&&(identical(other.correctIndex, correctIndex) || other.correctIndex == correctIndex)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,chosenIndex,correctIndex,correct,explanation,evidence);

@override
String toString() {
  return 'QuestionResult(index: $index, chosenIndex: $chosenIndex, correctIndex: $correctIndex, correct: $correct, explanation: $explanation, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class _$QuestionResultCopyWith<$Res> implements $QuestionResultCopyWith<$Res> {
  factory _$QuestionResultCopyWith(_QuestionResult value, $Res Function(_QuestionResult) _then) = __$QuestionResultCopyWithImpl;
@override @useResult
$Res call({
 int? index, int? chosenIndex, int? correctIndex, bool? correct, String? explanation, String? evidence
});




}
/// @nodoc
class __$QuestionResultCopyWithImpl<$Res>
    implements _$QuestionResultCopyWith<$Res> {
  __$QuestionResultCopyWithImpl(this._self, this._then);

  final _QuestionResult _self;
  final $Res Function(_QuestionResult) _then;

/// Create a copy of QuestionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? chosenIndex = freezed,Object? correctIndex = freezed,Object? correct = freezed,Object? explanation = freezed,Object? evidence = freezed,}) {
  return _then(_QuestionResult(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,chosenIndex: freezed == chosenIndex ? _self.chosenIndex : chosenIndex // ignore: cast_nullable_to_non_nullable
as int?,correctIndex: freezed == correctIndex ? _self.correctIndex : correctIndex // ignore: cast_nullable_to_non_nullable
as int?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
