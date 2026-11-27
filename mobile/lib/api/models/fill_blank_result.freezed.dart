// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fill_blank_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FillBlankResult {

 int? get index; String? get given; String? get answer; bool? get correct;
/// Create a copy of FillBlankResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FillBlankResultCopyWith<FillBlankResult> get copyWith => _$FillBlankResultCopyWithImpl<FillBlankResult>(this as FillBlankResult, _$identity);

  /// Serializes this FillBlankResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FillBlankResult&&(identical(other.index, index) || other.index == index)&&(identical(other.given, given) || other.given == given)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.correct, correct) || other.correct == correct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,given,answer,correct);

@override
String toString() {
  return 'FillBlankResult(index: $index, given: $given, answer: $answer, correct: $correct)';
}


}

/// @nodoc
abstract mixin class $FillBlankResultCopyWith<$Res>  {
  factory $FillBlankResultCopyWith(FillBlankResult value, $Res Function(FillBlankResult) _then) = _$FillBlankResultCopyWithImpl;
@useResult
$Res call({
 int? index, String? given, String? answer, bool? correct
});




}
/// @nodoc
class _$FillBlankResultCopyWithImpl<$Res>
    implements $FillBlankResultCopyWith<$Res> {
  _$FillBlankResultCopyWithImpl(this._self, this._then);

  final FillBlankResult _self;
  final $Res Function(FillBlankResult) _then;

/// Create a copy of FillBlankResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = freezed,Object? given = freezed,Object? answer = freezed,Object? correct = freezed,}) {
  return _then(_self.copyWith(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,given: freezed == given ? _self.given : given // ignore: cast_nullable_to_non_nullable
as String?,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [FillBlankResult].
extension FillBlankResultPatterns on FillBlankResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FillBlankResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FillBlankResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FillBlankResult value)  $default,){
final _that = this;
switch (_that) {
case _FillBlankResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FillBlankResult value)?  $default,){
final _that = this;
switch (_that) {
case _FillBlankResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? index,  String? given,  String? answer,  bool? correct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FillBlankResult() when $default != null:
return $default(_that.index,_that.given,_that.answer,_that.correct);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? index,  String? given,  String? answer,  bool? correct)  $default,) {final _that = this;
switch (_that) {
case _FillBlankResult():
return $default(_that.index,_that.given,_that.answer,_that.correct);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? index,  String? given,  String? answer,  bool? correct)?  $default,) {final _that = this;
switch (_that) {
case _FillBlankResult() when $default != null:
return $default(_that.index,_that.given,_that.answer,_that.correct);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FillBlankResult implements FillBlankResult {
  const _FillBlankResult({this.index, this.given, this.answer, this.correct});
  factory _FillBlankResult.fromJson(Map<String, dynamic> json) => _$FillBlankResultFromJson(json);

@override final  int? index;
@override final  String? given;
@override final  String? answer;
@override final  bool? correct;

/// Create a copy of FillBlankResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FillBlankResultCopyWith<_FillBlankResult> get copyWith => __$FillBlankResultCopyWithImpl<_FillBlankResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FillBlankResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FillBlankResult&&(identical(other.index, index) || other.index == index)&&(identical(other.given, given) || other.given == given)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.correct, correct) || other.correct == correct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,given,answer,correct);

@override
String toString() {
  return 'FillBlankResult(index: $index, given: $given, answer: $answer, correct: $correct)';
}


}

/// @nodoc
abstract mixin class _$FillBlankResultCopyWith<$Res> implements $FillBlankResultCopyWith<$Res> {
  factory _$FillBlankResultCopyWith(_FillBlankResult value, $Res Function(_FillBlankResult) _then) = __$FillBlankResultCopyWithImpl;
@override @useResult
$Res call({
 int? index, String? given, String? answer, bool? correct
});




}
/// @nodoc
class __$FillBlankResultCopyWithImpl<$Res>
    implements _$FillBlankResultCopyWith<$Res> {
  __$FillBlankResultCopyWithImpl(this._self, this._then);

  final _FillBlankResult _self;
  final $Res Function(_FillBlankResult) _then;

/// Create a copy of FillBlankResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? given = freezed,Object? answer = freezed,Object? correct = freezed,}) {
  return _then(_FillBlankResult(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,given: freezed == given ? _self.given : given // ignore: cast_nullable_to_non_nullable
as String?,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String?,correct: freezed == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
