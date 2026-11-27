// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'operation_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OperationStats {

 String? get operation; int? get reviewed; int? get incorrect; double? get errorRate;
/// Create a copy of OperationStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OperationStatsCopyWith<OperationStats> get copyWith => _$OperationStatsCopyWithImpl<OperationStats>(this as OperationStats, _$identity);

  /// Serializes this OperationStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OperationStats&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.incorrect, incorrect) || other.incorrect == incorrect)&&(identical(other.errorRate, errorRate) || other.errorRate == errorRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,operation,reviewed,incorrect,errorRate);

@override
String toString() {
  return 'OperationStats(operation: $operation, reviewed: $reviewed, incorrect: $incorrect, errorRate: $errorRate)';
}


}

/// @nodoc
abstract mixin class $OperationStatsCopyWith<$Res>  {
  factory $OperationStatsCopyWith(OperationStats value, $Res Function(OperationStats) _then) = _$OperationStatsCopyWithImpl;
@useResult
$Res call({
 String? operation, int? reviewed, int? incorrect, double? errorRate
});




}
/// @nodoc
class _$OperationStatsCopyWithImpl<$Res>
    implements $OperationStatsCopyWith<$Res> {
  _$OperationStatsCopyWithImpl(this._self, this._then);

  final OperationStats _self;
  final $Res Function(OperationStats) _then;

/// Create a copy of OperationStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operation = freezed,Object? reviewed = freezed,Object? incorrect = freezed,Object? errorRate = freezed,}) {
  return _then(_self.copyWith(
operation: freezed == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String?,reviewed: freezed == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int?,incorrect: freezed == incorrect ? _self.incorrect : incorrect // ignore: cast_nullable_to_non_nullable
as int?,errorRate: freezed == errorRate ? _self.errorRate : errorRate // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [OperationStats].
extension OperationStatsPatterns on OperationStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OperationStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OperationStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OperationStats value)  $default,){
final _that = this;
switch (_that) {
case _OperationStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OperationStats value)?  $default,){
final _that = this;
switch (_that) {
case _OperationStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? operation,  int? reviewed,  int? incorrect,  double? errorRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OperationStats() when $default != null:
return $default(_that.operation,_that.reviewed,_that.incorrect,_that.errorRate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? operation,  int? reviewed,  int? incorrect,  double? errorRate)  $default,) {final _that = this;
switch (_that) {
case _OperationStats():
return $default(_that.operation,_that.reviewed,_that.incorrect,_that.errorRate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? operation,  int? reviewed,  int? incorrect,  double? errorRate)?  $default,) {final _that = this;
switch (_that) {
case _OperationStats() when $default != null:
return $default(_that.operation,_that.reviewed,_that.incorrect,_that.errorRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OperationStats implements OperationStats {
  const _OperationStats({this.operation, this.reviewed, this.incorrect, this.errorRate});
  factory _OperationStats.fromJson(Map<String, dynamic> json) => _$OperationStatsFromJson(json);

@override final  String? operation;
@override final  int? reviewed;
@override final  int? incorrect;
@override final  double? errorRate;

/// Create a copy of OperationStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OperationStatsCopyWith<_OperationStats> get copyWith => __$OperationStatsCopyWithImpl<_OperationStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OperationStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OperationStats&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.incorrect, incorrect) || other.incorrect == incorrect)&&(identical(other.errorRate, errorRate) || other.errorRate == errorRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,operation,reviewed,incorrect,errorRate);

@override
String toString() {
  return 'OperationStats(operation: $operation, reviewed: $reviewed, incorrect: $incorrect, errorRate: $errorRate)';
}


}

/// @nodoc
abstract mixin class _$OperationStatsCopyWith<$Res> implements $OperationStatsCopyWith<$Res> {
  factory _$OperationStatsCopyWith(_OperationStats value, $Res Function(_OperationStats) _then) = __$OperationStatsCopyWithImpl;
@override @useResult
$Res call({
 String? operation, int? reviewed, int? incorrect, double? errorRate
});




}
/// @nodoc
class __$OperationStatsCopyWithImpl<$Res>
    implements _$OperationStatsCopyWith<$Res> {
  __$OperationStatsCopyWithImpl(this._self, this._then);

  final _OperationStats _self;
  final $Res Function(_OperationStats) _then;

/// Create a copy of OperationStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operation = freezed,Object? reviewed = freezed,Object? incorrect = freezed,Object? errorRate = freezed,}) {
  return _then(_OperationStats(
operation: freezed == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String?,reviewed: freezed == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int?,incorrect: freezed == incorrect ? _self.incorrect : incorrect // ignore: cast_nullable_to_non_nullable
as int?,errorRate: freezed == errorRate ? _self.errorRate : errorRate // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
