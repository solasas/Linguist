// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_minutes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DayMinutes {

 DateTime? get date; int? get minutes; bool? get active;
/// Create a copy of DayMinutes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayMinutesCopyWith<DayMinutes> get copyWith => _$DayMinutesCopyWithImpl<DayMinutes>(this as DayMinutes, _$identity);

  /// Serializes this DayMinutes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayMinutes&&(identical(other.date, date) || other.date == date)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,minutes,active);

@override
String toString() {
  return 'DayMinutes(date: $date, minutes: $minutes, active: $active)';
}


}

/// @nodoc
abstract mixin class $DayMinutesCopyWith<$Res>  {
  factory $DayMinutesCopyWith(DayMinutes value, $Res Function(DayMinutes) _then) = _$DayMinutesCopyWithImpl;
@useResult
$Res call({
 DateTime? date, int? minutes, bool? active
});




}
/// @nodoc
class _$DayMinutesCopyWithImpl<$Res>
    implements $DayMinutesCopyWith<$Res> {
  _$DayMinutesCopyWithImpl(this._self, this._then);

  final DayMinutes _self;
  final $Res Function(DayMinutes) _then;

/// Create a copy of DayMinutes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? minutes = freezed,Object? active = freezed,}) {
  return _then(_self.copyWith(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [DayMinutes].
extension DayMinutesPatterns on DayMinutes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayMinutes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayMinutes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayMinutes value)  $default,){
final _that = this;
switch (_that) {
case _DayMinutes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayMinutes value)?  $default,){
final _that = this;
switch (_that) {
case _DayMinutes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? date,  int? minutes,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayMinutes() when $default != null:
return $default(_that.date,_that.minutes,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? date,  int? minutes,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _DayMinutes():
return $default(_that.date,_that.minutes,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? date,  int? minutes,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _DayMinutes() when $default != null:
return $default(_that.date,_that.minutes,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DayMinutes implements DayMinutes {
  const _DayMinutes({this.date, this.minutes, this.active});
  factory _DayMinutes.fromJson(Map<String, dynamic> json) => _$DayMinutesFromJson(json);

@override final  DateTime? date;
@override final  int? minutes;
@override final  bool? active;

/// Create a copy of DayMinutes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayMinutesCopyWith<_DayMinutes> get copyWith => __$DayMinutesCopyWithImpl<_DayMinutes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayMinutesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayMinutes&&(identical(other.date, date) || other.date == date)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,minutes,active);

@override
String toString() {
  return 'DayMinutes(date: $date, minutes: $minutes, active: $active)';
}


}

/// @nodoc
abstract mixin class _$DayMinutesCopyWith<$Res> implements $DayMinutesCopyWith<$Res> {
  factory _$DayMinutesCopyWith(_DayMinutes value, $Res Function(_DayMinutes) _then) = __$DayMinutesCopyWithImpl;
@override @useResult
$Res call({
 DateTime? date, int? minutes, bool? active
});




}
/// @nodoc
class __$DayMinutesCopyWithImpl<$Res>
    implements _$DayMinutesCopyWith<$Res> {
  __$DayMinutesCopyWithImpl(this._self, this._then);

  final _DayMinutes _self;
  final $Res Function(_DayMinutes) _then;

/// Create a copy of DayMinutes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? minutes = freezed,Object? active = freezed,}) {
  return _then(_DayMinutes(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
