// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'next_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NextReview {

 int? get againDays; int? get hardDays; int? get goodDays; int? get easyDays;
/// Create a copy of NextReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NextReviewCopyWith<NextReview> get copyWith => _$NextReviewCopyWithImpl<NextReview>(this as NextReview, _$identity);

  /// Serializes this NextReview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NextReview&&(identical(other.againDays, againDays) || other.againDays == againDays)&&(identical(other.hardDays, hardDays) || other.hardDays == hardDays)&&(identical(other.goodDays, goodDays) || other.goodDays == goodDays)&&(identical(other.easyDays, easyDays) || other.easyDays == easyDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,againDays,hardDays,goodDays,easyDays);

@override
String toString() {
  return 'NextReview(againDays: $againDays, hardDays: $hardDays, goodDays: $goodDays, easyDays: $easyDays)';
}


}

/// @nodoc
abstract mixin class $NextReviewCopyWith<$Res>  {
  factory $NextReviewCopyWith(NextReview value, $Res Function(NextReview) _then) = _$NextReviewCopyWithImpl;
@useResult
$Res call({
 int? againDays, int? hardDays, int? goodDays, int? easyDays
});




}
/// @nodoc
class _$NextReviewCopyWithImpl<$Res>
    implements $NextReviewCopyWith<$Res> {
  _$NextReviewCopyWithImpl(this._self, this._then);

  final NextReview _self;
  final $Res Function(NextReview) _then;

/// Create a copy of NextReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? againDays = freezed,Object? hardDays = freezed,Object? goodDays = freezed,Object? easyDays = freezed,}) {
  return _then(_self.copyWith(
againDays: freezed == againDays ? _self.againDays : againDays // ignore: cast_nullable_to_non_nullable
as int?,hardDays: freezed == hardDays ? _self.hardDays : hardDays // ignore: cast_nullable_to_non_nullable
as int?,goodDays: freezed == goodDays ? _self.goodDays : goodDays // ignore: cast_nullable_to_non_nullable
as int?,easyDays: freezed == easyDays ? _self.easyDays : easyDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NextReview].
extension NextReviewPatterns on NextReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NextReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NextReview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NextReview value)  $default,){
final _that = this;
switch (_that) {
case _NextReview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NextReview value)?  $default,){
final _that = this;
switch (_that) {
case _NextReview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? againDays,  int? hardDays,  int? goodDays,  int? easyDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NextReview() when $default != null:
return $default(_that.againDays,_that.hardDays,_that.goodDays,_that.easyDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? againDays,  int? hardDays,  int? goodDays,  int? easyDays)  $default,) {final _that = this;
switch (_that) {
case _NextReview():
return $default(_that.againDays,_that.hardDays,_that.goodDays,_that.easyDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? againDays,  int? hardDays,  int? goodDays,  int? easyDays)?  $default,) {final _that = this;
switch (_that) {
case _NextReview() when $default != null:
return $default(_that.againDays,_that.hardDays,_that.goodDays,_that.easyDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NextReview implements NextReview {
  const _NextReview({this.againDays, this.hardDays, this.goodDays, this.easyDays});
  factory _NextReview.fromJson(Map<String, dynamic> json) => _$NextReviewFromJson(json);

@override final  int? againDays;
@override final  int? hardDays;
@override final  int? goodDays;
@override final  int? easyDays;

/// Create a copy of NextReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NextReviewCopyWith<_NextReview> get copyWith => __$NextReviewCopyWithImpl<_NextReview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NextReviewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextReview&&(identical(other.againDays, againDays) || other.againDays == againDays)&&(identical(other.hardDays, hardDays) || other.hardDays == hardDays)&&(identical(other.goodDays, goodDays) || other.goodDays == goodDays)&&(identical(other.easyDays, easyDays) || other.easyDays == easyDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,againDays,hardDays,goodDays,easyDays);

@override
String toString() {
  return 'NextReview(againDays: $againDays, hardDays: $hardDays, goodDays: $goodDays, easyDays: $easyDays)';
}


}

/// @nodoc
abstract mixin class _$NextReviewCopyWith<$Res> implements $NextReviewCopyWith<$Res> {
  factory _$NextReviewCopyWith(_NextReview value, $Res Function(_NextReview) _then) = __$NextReviewCopyWithImpl;
@override @useResult
$Res call({
 int? againDays, int? hardDays, int? goodDays, int? easyDays
});




}
/// @nodoc
class __$NextReviewCopyWithImpl<$Res>
    implements _$NextReviewCopyWith<$Res> {
  __$NextReviewCopyWithImpl(this._self, this._then);

  final _NextReview _self;
  final $Res Function(_NextReview) _then;

/// Create a copy of NextReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? againDays = freezed,Object? hardDays = freezed,Object? goodDays = freezed,Object? easyDays = freezed,}) {
  return _then(_NextReview(
againDays: freezed == againDays ? _self.againDays : againDays // ignore: cast_nullable_to_non_nullable
as int?,hardDays: freezed == hardDays ? _self.hardDays : hardDays // ignore: cast_nullable_to_non_nullable
as int?,goodDays: freezed == goodDays ? _self.goodDays : goodDays // ignore: cast_nullable_to_non_nullable
as int?,easyDays: freezed == easyDays ? _self.easyDays : easyDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
