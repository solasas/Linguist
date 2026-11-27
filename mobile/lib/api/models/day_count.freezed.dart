// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DayCount {

 DateTime? get date; int? get count;
/// Create a copy of DayCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayCountCopyWith<DayCount> get copyWith => _$DayCountCopyWithImpl<DayCount>(this as DayCount, _$identity);

  /// Serializes this DayCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayCount&&(identical(other.date, date) || other.date == date)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,count);

@override
String toString() {
  return 'DayCount(date: $date, count: $count)';
}


}

/// @nodoc
abstract mixin class $DayCountCopyWith<$Res>  {
  factory $DayCountCopyWith(DayCount value, $Res Function(DayCount) _then) = _$DayCountCopyWithImpl;
@useResult
$Res call({
 DateTime? date, int? count
});




}
/// @nodoc
class _$DayCountCopyWithImpl<$Res>
    implements $DayCountCopyWith<$Res> {
  _$DayCountCopyWithImpl(this._self, this._then);

  final DayCount _self;
  final $Res Function(DayCount) _then;

/// Create a copy of DayCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? count = freezed,}) {
  return _then(_self.copyWith(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DayCount].
extension DayCountPatterns on DayCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayCount value)  $default,){
final _that = this;
switch (_that) {
case _DayCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayCount value)?  $default,){
final _that = this;
switch (_that) {
case _DayCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? date,  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayCount() when $default != null:
return $default(_that.date,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? date,  int? count)  $default,) {final _that = this;
switch (_that) {
case _DayCount():
return $default(_that.date,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? date,  int? count)?  $default,) {final _that = this;
switch (_that) {
case _DayCount() when $default != null:
return $default(_that.date,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DayCount implements DayCount {
  const _DayCount({this.date, this.count});
  factory _DayCount.fromJson(Map<String, dynamic> json) => _$DayCountFromJson(json);

@override final  DateTime? date;
@override final  int? count;

/// Create a copy of DayCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayCountCopyWith<_DayCount> get copyWith => __$DayCountCopyWithImpl<_DayCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayCount&&(identical(other.date, date) || other.date == date)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,count);

@override
String toString() {
  return 'DayCount(date: $date, count: $count)';
}


}

/// @nodoc
abstract mixin class _$DayCountCopyWith<$Res> implements $DayCountCopyWith<$Res> {
  factory _$DayCountCopyWith(_DayCount value, $Res Function(_DayCount) _then) = __$DayCountCopyWithImpl;
@override @useResult
$Res call({
 DateTime? date, int? count
});




}
/// @nodoc
class __$DayCountCopyWithImpl<$Res>
    implements _$DayCountCopyWith<$Res> {
  __$DayCountCopyWithImpl(this._self, this._then);

  final _DayCount _self;
  final $Res Function(_DayCount) _then;

/// Create a copy of DayCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? count = freezed,}) {
  return _then(_DayCount(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
