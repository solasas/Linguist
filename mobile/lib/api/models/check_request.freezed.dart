// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckRequest {

 int get chosenIndex;
/// Create a copy of CheckRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckRequestCopyWith<CheckRequest> get copyWith => _$CheckRequestCopyWithImpl<CheckRequest>(this as CheckRequest, _$identity);

  /// Serializes this CheckRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckRequest&&(identical(other.chosenIndex, chosenIndex) || other.chosenIndex == chosenIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chosenIndex);

@override
String toString() {
  return 'CheckRequest(chosenIndex: $chosenIndex)';
}


}

/// @nodoc
abstract mixin class $CheckRequestCopyWith<$Res>  {
  factory $CheckRequestCopyWith(CheckRequest value, $Res Function(CheckRequest) _then) = _$CheckRequestCopyWithImpl;
@useResult
$Res call({
 int chosenIndex
});




}
/// @nodoc
class _$CheckRequestCopyWithImpl<$Res>
    implements $CheckRequestCopyWith<$Res> {
  _$CheckRequestCopyWithImpl(this._self, this._then);

  final CheckRequest _self;
  final $Res Function(CheckRequest) _then;

/// Create a copy of CheckRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chosenIndex = null,}) {
  return _then(_self.copyWith(
chosenIndex: null == chosenIndex ? _self.chosenIndex : chosenIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckRequest].
extension CheckRequestPatterns on CheckRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckRequest value)  $default,){
final _that = this;
switch (_that) {
case _CheckRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CheckRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int chosenIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckRequest() when $default != null:
return $default(_that.chosenIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int chosenIndex)  $default,) {final _that = this;
switch (_that) {
case _CheckRequest():
return $default(_that.chosenIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int chosenIndex)?  $default,) {final _that = this;
switch (_that) {
case _CheckRequest() when $default != null:
return $default(_that.chosenIndex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckRequest implements CheckRequest {
  const _CheckRequest({required this.chosenIndex});
  factory _CheckRequest.fromJson(Map<String, dynamic> json) => _$CheckRequestFromJson(json);

@override final  int chosenIndex;

/// Create a copy of CheckRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckRequestCopyWith<_CheckRequest> get copyWith => __$CheckRequestCopyWithImpl<_CheckRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckRequest&&(identical(other.chosenIndex, chosenIndex) || other.chosenIndex == chosenIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chosenIndex);

@override
String toString() {
  return 'CheckRequest(chosenIndex: $chosenIndex)';
}


}

/// @nodoc
abstract mixin class _$CheckRequestCopyWith<$Res> implements $CheckRequestCopyWith<$Res> {
  factory _$CheckRequestCopyWith(_CheckRequest value, $Res Function(_CheckRequest) _then) = __$CheckRequestCopyWithImpl;
@override @useResult
$Res call({
 int chosenIndex
});




}
/// @nodoc
class __$CheckRequestCopyWithImpl<$Res>
    implements _$CheckRequestCopyWith<$Res> {
  __$CheckRequestCopyWithImpl(this._self, this._then);

  final _CheckRequest _self;
  final $Res Function(_CheckRequest) _then;

/// Create a copy of CheckRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chosenIndex = null,}) {
  return _then(_CheckRequest(
chosenIndex: null == chosenIndex ? _self.chosenIndex : chosenIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
