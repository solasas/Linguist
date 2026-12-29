// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tap_sharing_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TapSharingRequest {

 bool get enabled;
/// Create a copy of TapSharingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TapSharingRequestCopyWith<TapSharingRequest> get copyWith => _$TapSharingRequestCopyWithImpl<TapSharingRequest>(this as TapSharingRequest, _$identity);

  /// Serializes this TapSharingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TapSharingRequest&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'TapSharingRequest(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $TapSharingRequestCopyWith<$Res>  {
  factory $TapSharingRequestCopyWith(TapSharingRequest value, $Res Function(TapSharingRequest) _then) = _$TapSharingRequestCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$TapSharingRequestCopyWithImpl<$Res>
    implements $TapSharingRequestCopyWith<$Res> {
  _$TapSharingRequestCopyWithImpl(this._self, this._then);

  final TapSharingRequest _self;
  final $Res Function(TapSharingRequest) _then;

/// Create a copy of TapSharingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TapSharingRequest].
extension TapSharingRequestPatterns on TapSharingRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TapSharingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TapSharingRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TapSharingRequest value)  $default,){
final _that = this;
switch (_that) {
case _TapSharingRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TapSharingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TapSharingRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TapSharingRequest() when $default != null:
return $default(_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled)  $default,) {final _that = this;
switch (_that) {
case _TapSharingRequest():
return $default(_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _TapSharingRequest() when $default != null:
return $default(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TapSharingRequest implements TapSharingRequest {
  const _TapSharingRequest({required this.enabled});
  factory _TapSharingRequest.fromJson(Map<String, dynamic> json) => _$TapSharingRequestFromJson(json);

@override final  bool enabled;

/// Create a copy of TapSharingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TapSharingRequestCopyWith<_TapSharingRequest> get copyWith => __$TapSharingRequestCopyWithImpl<_TapSharingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TapSharingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TapSharingRequest&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'TapSharingRequest(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$TapSharingRequestCopyWith<$Res> implements $TapSharingRequestCopyWith<$Res> {
  factory _$TapSharingRequestCopyWith(_TapSharingRequest value, $Res Function(_TapSharingRequest) _then) = __$TapSharingRequestCopyWithImpl;
@override @useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$TapSharingRequestCopyWithImpl<$Res>
    implements _$TapSharingRequestCopyWith<$Res> {
  __$TapSharingRequestCopyWithImpl(this._self, this._then);

  final _TapSharingRequest _self;
  final $Res Function(_TapSharingRequest) _then;

/// Create a copy of TapSharingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_TapSharingRequest(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
