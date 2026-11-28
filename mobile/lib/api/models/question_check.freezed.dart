// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_check.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionCheck {

 int? get index; int? get chosenIndex; bool? get correct; int? get correctIndex; String? get explanation; String? get evidence;
/// Create a copy of QuestionCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCheckCopyWith<QuestionCheck> get copyWith => _$QuestionCheckCopyWithImpl<QuestionCheck>(this as QuestionCheck, _$identity);

  /// Serializes this QuestionCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionCheck&&(identical(other.index, index) || other.index == index)&&(identical(other.chosenIndex, chosenIndex) || other.chosenIndex == chosenIndex)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.correctIndex, correctIndex) || other.correctIndex == correctIndex)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,chosenIndex,correct,correctIndex,explanation,evidence);

@override
String toString() {
  return 'QuestionCheck(index: $index, chosenIndex: $chosenIndex, correct: $correct, correctIndex: $correctIndex, explanation: $explanation, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class $QuestionCheckCopyWith<$Res>  {
  factory $QuestionCheckCopyWith(QuestionCheck value, $Res Function(QuestionCheck) _then) = _$QuestionCheckCopyWithImpl;
@useResult
$Res call({
 int? index, int? chosenIndex, bool? correct, int? correctIndex, String? explanation, String? evidence
});




}
/// @nodoc
class _$QuestionCheckCopyWithImpl<$Res>
    implements $QuestionCheckCopyWith<$Res> {
  _$QuestionCheckCopyWithImpl(this._self, this._then);

  final QuestionCheck _self;
  final $Res Function(QuestionCheck) _then;

/// Create a copy of QuestionCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = freezed,Object? chosenIndex = freezed,Object? correct = freezed,Object? correctIndex = freezed,Object? explanation = freezed,Object? evidence = freezed,}) {
  return _then(_self.copyWith(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,chosenIndex: freezed == chosenIndex ? _self.chosenIndex : chosenIndex // ignore: cast_nullable_to_non_nullable
as int?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool?,correctIndex: freezed == correctIndex ? _self.correctIndex : correctIndex // ignore: cast_nullable_to_non_nullable
as int?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionCheck].
extension QuestionCheckPatterns on QuestionCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionCheck value)  $default,){
final _that = this;
switch (_that) {
case _QuestionCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionCheck value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? index,  int? chosenIndex,  bool? correct,  int? correctIndex,  String? explanation,  String? evidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionCheck() when $default != null:
return $default(_that.index,_that.chosenIndex,_that.correct,_that.correctIndex,_that.explanation,_that.evidence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? index,  int? chosenIndex,  bool? correct,  int? correctIndex,  String? explanation,  String? evidence)  $default,) {final _that = this;
switch (_that) {
case _QuestionCheck():
return $default(_that.index,_that.chosenIndex,_that.correct,_that.correctIndex,_that.explanation,_that.evidence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? index,  int? chosenIndex,  bool? correct,  int? correctIndex,  String? explanation,  String? evidence)?  $default,) {final _that = this;
switch (_that) {
case _QuestionCheck() when $default != null:
return $default(_that.index,_that.chosenIndex,_that.correct,_that.correctIndex,_that.explanation,_that.evidence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionCheck implements QuestionCheck {
  const _QuestionCheck({this.index, this.chosenIndex, this.correct, this.correctIndex, this.explanation, this.evidence});
  factory _QuestionCheck.fromJson(Map<String, dynamic> json) => _$QuestionCheckFromJson(json);

@override final  int? index;
@override final  int? chosenIndex;
@override final  bool? correct;
@override final  int? correctIndex;
@override final  String? explanation;
@override final  String? evidence;

/// Create a copy of QuestionCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionCheckCopyWith<_QuestionCheck> get copyWith => __$QuestionCheckCopyWithImpl<_QuestionCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionCheckToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionCheck&&(identical(other.index, index) || other.index == index)&&(identical(other.chosenIndex, chosenIndex) || other.chosenIndex == chosenIndex)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.correctIndex, correctIndex) || other.correctIndex == correctIndex)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,chosenIndex,correct,correctIndex,explanation,evidence);

@override
String toString() {
  return 'QuestionCheck(index: $index, chosenIndex: $chosenIndex, correct: $correct, correctIndex: $correctIndex, explanation: $explanation, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class _$QuestionCheckCopyWith<$Res> implements $QuestionCheckCopyWith<$Res> {
  factory _$QuestionCheckCopyWith(_QuestionCheck value, $Res Function(_QuestionCheck) _then) = __$QuestionCheckCopyWithImpl;
@override @useResult
$Res call({
 int? index, int? chosenIndex, bool? correct, int? correctIndex, String? explanation, String? evidence
});




}
/// @nodoc
class __$QuestionCheckCopyWithImpl<$Res>
    implements _$QuestionCheckCopyWith<$Res> {
  __$QuestionCheckCopyWithImpl(this._self, this._then);

  final _QuestionCheck _self;
  final $Res Function(_QuestionCheck) _then;

/// Create a copy of QuestionCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? chosenIndex = freezed,Object? correct = freezed,Object? correctIndex = freezed,Object? explanation = freezed,Object? evidence = freezed,}) {
  return _then(_QuestionCheck(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,chosenIndex: freezed == chosenIndex ? _self.chosenIndex : chosenIndex // ignore: cast_nullable_to_non_nullable
as int?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool?,correctIndex: freezed == correctIndex ? _self.correctIndex : correctIndex // ignore: cast_nullable_to_non_nullable
as int?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,evidence: freezed == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
