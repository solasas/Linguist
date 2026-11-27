// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewResult {

 int? get id; int? get grade; double? get ease; int? get intervalDays; int? get repetitions; DateTime? get dueAt; DateTime? get lastReviewedAt;
/// Create a copy of ReviewResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewResultCopyWith<ReviewResult> get copyWith => _$ReviewResultCopyWithImpl<ReviewResult>(this as ReviewResult, _$identity);

  /// Serializes this ReviewResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewResult&&(identical(other.id, id) || other.id == id)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.ease, ease) || other.ease == ease)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,grade,ease,intervalDays,repetitions,dueAt,lastReviewedAt);

@override
String toString() {
  return 'ReviewResult(id: $id, grade: $grade, ease: $ease, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt, lastReviewedAt: $lastReviewedAt)';
}


}

/// @nodoc
abstract mixin class $ReviewResultCopyWith<$Res>  {
  factory $ReviewResultCopyWith(ReviewResult value, $Res Function(ReviewResult) _then) = _$ReviewResultCopyWithImpl;
@useResult
$Res call({
 int? id, int? grade, double? ease, int? intervalDays, int? repetitions, DateTime? dueAt, DateTime? lastReviewedAt
});




}
/// @nodoc
class _$ReviewResultCopyWithImpl<$Res>
    implements $ReviewResultCopyWith<$Res> {
  _$ReviewResultCopyWithImpl(this._self, this._then);

  final ReviewResult _self;
  final $Res Function(ReviewResult) _then;

/// Create a copy of ReviewResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? grade = freezed,Object? ease = freezed,Object? intervalDays = freezed,Object? repetitions = freezed,Object? dueAt = freezed,Object? lastReviewedAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,grade: freezed == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as int?,ease: freezed == ease ? _self.ease : ease // ignore: cast_nullable_to_non_nullable
as double?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,repetitions: freezed == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int?,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewResult].
extension ReviewResultPatterns on ReviewResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewResult value)  $default,){
final _that = this;
switch (_that) {
case _ReviewResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewResult value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int? grade,  double? ease,  int? intervalDays,  int? repetitions,  DateTime? dueAt,  DateTime? lastReviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewResult() when $default != null:
return $default(_that.id,_that.grade,_that.ease,_that.intervalDays,_that.repetitions,_that.dueAt,_that.lastReviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int? grade,  double? ease,  int? intervalDays,  int? repetitions,  DateTime? dueAt,  DateTime? lastReviewedAt)  $default,) {final _that = this;
switch (_that) {
case _ReviewResult():
return $default(_that.id,_that.grade,_that.ease,_that.intervalDays,_that.repetitions,_that.dueAt,_that.lastReviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int? grade,  double? ease,  int? intervalDays,  int? repetitions,  DateTime? dueAt,  DateTime? lastReviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _ReviewResult() when $default != null:
return $default(_that.id,_that.grade,_that.ease,_that.intervalDays,_that.repetitions,_that.dueAt,_that.lastReviewedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewResult implements ReviewResult {
  const _ReviewResult({this.id, this.grade, this.ease, this.intervalDays, this.repetitions, this.dueAt, this.lastReviewedAt});
  factory _ReviewResult.fromJson(Map<String, dynamic> json) => _$ReviewResultFromJson(json);

@override final  int? id;
@override final  int? grade;
@override final  double? ease;
@override final  int? intervalDays;
@override final  int? repetitions;
@override final  DateTime? dueAt;
@override final  DateTime? lastReviewedAt;

/// Create a copy of ReviewResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewResultCopyWith<_ReviewResult> get copyWith => __$ReviewResultCopyWithImpl<_ReviewResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewResult&&(identical(other.id, id) || other.id == id)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.ease, ease) || other.ease == ease)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,grade,ease,intervalDays,repetitions,dueAt,lastReviewedAt);

@override
String toString() {
  return 'ReviewResult(id: $id, grade: $grade, ease: $ease, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt, lastReviewedAt: $lastReviewedAt)';
}


}

/// @nodoc
abstract mixin class _$ReviewResultCopyWith<$Res> implements $ReviewResultCopyWith<$Res> {
  factory _$ReviewResultCopyWith(_ReviewResult value, $Res Function(_ReviewResult) _then) = __$ReviewResultCopyWithImpl;
@override @useResult
$Res call({
 int? id, int? grade, double? ease, int? intervalDays, int? repetitions, DateTime? dueAt, DateTime? lastReviewedAt
});




}
/// @nodoc
class __$ReviewResultCopyWithImpl<$Res>
    implements _$ReviewResultCopyWith<$Res> {
  __$ReviewResultCopyWithImpl(this._self, this._then);

  final _ReviewResult _self;
  final $Res Function(_ReviewResult) _then;

/// Create a copy of ReviewResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? grade = freezed,Object? ease = freezed,Object? intervalDays = freezed,Object? repetitions = freezed,Object? dueAt = freezed,Object? lastReviewedAt = freezed,}) {
  return _then(_ReviewResult(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,grade: freezed == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as int?,ease: freezed == ease ? _self.ease : ease // ignore: cast_nullable_to_non_nullable
as double?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,repetitions: freezed == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int?,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
