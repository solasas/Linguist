// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_language_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateLanguageRequest {

 UpdateLanguageRequestCefrLevel get cefrLevel;
/// Create a copy of UpdateLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateLanguageRequestCopyWith<UpdateLanguageRequest> get copyWith => _$UpdateLanguageRequestCopyWithImpl<UpdateLanguageRequest>(this as UpdateLanguageRequest, _$identity);

  /// Serializes this UpdateLanguageRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateLanguageRequest&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cefrLevel);

@override
String toString() {
  return 'UpdateLanguageRequest(cefrLevel: $cefrLevel)';
}


}

/// @nodoc
abstract mixin class $UpdateLanguageRequestCopyWith<$Res>  {
  factory $UpdateLanguageRequestCopyWith(UpdateLanguageRequest value, $Res Function(UpdateLanguageRequest) _then) = _$UpdateLanguageRequestCopyWithImpl;
@useResult
$Res call({
 UpdateLanguageRequestCefrLevel cefrLevel
});




}
/// @nodoc
class _$UpdateLanguageRequestCopyWithImpl<$Res>
    implements $UpdateLanguageRequestCopyWith<$Res> {
  _$UpdateLanguageRequestCopyWithImpl(this._self, this._then);

  final UpdateLanguageRequest _self;
  final $Res Function(UpdateLanguageRequest) _then;

/// Create a copy of UpdateLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cefrLevel = null,}) {
  return _then(_self.copyWith(
cefrLevel: null == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as UpdateLanguageRequestCefrLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateLanguageRequest].
extension UpdateLanguageRequestPatterns on UpdateLanguageRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateLanguageRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateLanguageRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateLanguageRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateLanguageRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateLanguageRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateLanguageRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UpdateLanguageRequestCefrLevel cefrLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateLanguageRequest() when $default != null:
return $default(_that.cefrLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UpdateLanguageRequestCefrLevel cefrLevel)  $default,) {final _that = this;
switch (_that) {
case _UpdateLanguageRequest():
return $default(_that.cefrLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UpdateLanguageRequestCefrLevel cefrLevel)?  $default,) {final _that = this;
switch (_that) {
case _UpdateLanguageRequest() when $default != null:
return $default(_that.cefrLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateLanguageRequest implements UpdateLanguageRequest {
  const _UpdateLanguageRequest({required this.cefrLevel});
  factory _UpdateLanguageRequest.fromJson(Map<String, dynamic> json) => _$UpdateLanguageRequestFromJson(json);

@override final  UpdateLanguageRequestCefrLevel cefrLevel;

/// Create a copy of UpdateLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateLanguageRequestCopyWith<_UpdateLanguageRequest> get copyWith => __$UpdateLanguageRequestCopyWithImpl<_UpdateLanguageRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateLanguageRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateLanguageRequest&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cefrLevel);

@override
String toString() {
  return 'UpdateLanguageRequest(cefrLevel: $cefrLevel)';
}


}

/// @nodoc
abstract mixin class _$UpdateLanguageRequestCopyWith<$Res> implements $UpdateLanguageRequestCopyWith<$Res> {
  factory _$UpdateLanguageRequestCopyWith(_UpdateLanguageRequest value, $Res Function(_UpdateLanguageRequest) _then) = __$UpdateLanguageRequestCopyWithImpl;
@override @useResult
$Res call({
 UpdateLanguageRequestCefrLevel cefrLevel
});




}
/// @nodoc
class __$UpdateLanguageRequestCopyWithImpl<$Res>
    implements _$UpdateLanguageRequestCopyWith<$Res> {
  __$UpdateLanguageRequestCopyWithImpl(this._self, this._then);

  final _UpdateLanguageRequest _self;
  final $Res Function(_UpdateLanguageRequest) _then;

/// Create a copy of UpdateLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cefrLevel = null,}) {
  return _then(_UpdateLanguageRequest(
cefrLevel: null == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as UpdateLanguageRequestCefrLevel,
  ));
}


}

// dart format on
