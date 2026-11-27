// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'start_session_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StartSessionRequest {

 StartSessionRequestKind get kind;
/// Create a copy of StartSessionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartSessionRequestCopyWith<StartSessionRequest> get copyWith => _$StartSessionRequestCopyWithImpl<StartSessionRequest>(this as StartSessionRequest, _$identity);

  /// Serializes this StartSessionRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartSessionRequest&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind);

@override
String toString() {
  return 'StartSessionRequest(kind: $kind)';
}


}

/// @nodoc
abstract mixin class $StartSessionRequestCopyWith<$Res>  {
  factory $StartSessionRequestCopyWith(StartSessionRequest value, $Res Function(StartSessionRequest) _then) = _$StartSessionRequestCopyWithImpl;
@useResult
$Res call({
 StartSessionRequestKind kind
});




}
/// @nodoc
class _$StartSessionRequestCopyWithImpl<$Res>
    implements $StartSessionRequestCopyWith<$Res> {
  _$StartSessionRequestCopyWithImpl(this._self, this._then);

  final StartSessionRequest _self;
  final $Res Function(StartSessionRequest) _then;

/// Create a copy of StartSessionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StartSessionRequestKind,
  ));
}

}


/// Adds pattern-matching-related methods to [StartSessionRequest].
extension StartSessionRequestPatterns on StartSessionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartSessionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartSessionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartSessionRequest value)  $default,){
final _that = this;
switch (_that) {
case _StartSessionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartSessionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _StartSessionRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StartSessionRequestKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartSessionRequest() when $default != null:
return $default(_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StartSessionRequestKind kind)  $default,) {final _that = this;
switch (_that) {
case _StartSessionRequest():
return $default(_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StartSessionRequestKind kind)?  $default,) {final _that = this;
switch (_that) {
case _StartSessionRequest() when $default != null:
return $default(_that.kind);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartSessionRequest implements StartSessionRequest {
  const _StartSessionRequest({required this.kind});
  factory _StartSessionRequest.fromJson(Map<String, dynamic> json) => _$StartSessionRequestFromJson(json);

@override final  StartSessionRequestKind kind;

/// Create a copy of StartSessionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartSessionRequestCopyWith<_StartSessionRequest> get copyWith => __$StartSessionRequestCopyWithImpl<_StartSessionRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartSessionRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartSessionRequest&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind);

@override
String toString() {
  return 'StartSessionRequest(kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$StartSessionRequestCopyWith<$Res> implements $StartSessionRequestCopyWith<$Res> {
  factory _$StartSessionRequestCopyWith(_StartSessionRequest value, $Res Function(_StartSessionRequest) _then) = __$StartSessionRequestCopyWithImpl;
@override @useResult
$Res call({
 StartSessionRequestKind kind
});




}
/// @nodoc
class __$StartSessionRequestCopyWithImpl<$Res>
    implements _$StartSessionRequestCopyWith<$Res> {
  __$StartSessionRequestCopyWithImpl(this._self, this._then);

  final _StartSessionRequest _self;
  final $Res Function(_StartSessionRequest) _then;

/// Create a copy of StartSessionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(_StartSessionRequest(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StartSessionRequestKind,
  ));
}


}

// dart format on
