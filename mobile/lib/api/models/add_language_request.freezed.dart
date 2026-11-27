// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_language_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddLanguageRequest {

 String get targetLanguage; AddLanguageRequestCefrLevel get cefrLevel;
/// Create a copy of AddLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddLanguageRequestCopyWith<AddLanguageRequest> get copyWith => _$AddLanguageRequestCopyWithImpl<AddLanguageRequest>(this as AddLanguageRequest, _$identity);

  /// Serializes this AddLanguageRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddLanguageRequest&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,targetLanguage,cefrLevel);

@override
String toString() {
  return 'AddLanguageRequest(targetLanguage: $targetLanguage, cefrLevel: $cefrLevel)';
}


}

/// @nodoc
abstract mixin class $AddLanguageRequestCopyWith<$Res>  {
  factory $AddLanguageRequestCopyWith(AddLanguageRequest value, $Res Function(AddLanguageRequest) _then) = _$AddLanguageRequestCopyWithImpl;
@useResult
$Res call({
 String targetLanguage, AddLanguageRequestCefrLevel cefrLevel
});




}
/// @nodoc
class _$AddLanguageRequestCopyWithImpl<$Res>
    implements $AddLanguageRequestCopyWith<$Res> {
  _$AddLanguageRequestCopyWithImpl(this._self, this._then);

  final AddLanguageRequest _self;
  final $Res Function(AddLanguageRequest) _then;

/// Create a copy of AddLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetLanguage = null,Object? cefrLevel = null,}) {
  return _then(_self.copyWith(
targetLanguage: null == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String,cefrLevel: null == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as AddLanguageRequestCefrLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [AddLanguageRequest].
extension AddLanguageRequestPatterns on AddLanguageRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddLanguageRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddLanguageRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddLanguageRequest value)  $default,){
final _that = this;
switch (_that) {
case _AddLanguageRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddLanguageRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AddLanguageRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String targetLanguage,  AddLanguageRequestCefrLevel cefrLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddLanguageRequest() when $default != null:
return $default(_that.targetLanguage,_that.cefrLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String targetLanguage,  AddLanguageRequestCefrLevel cefrLevel)  $default,) {final _that = this;
switch (_that) {
case _AddLanguageRequest():
return $default(_that.targetLanguage,_that.cefrLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String targetLanguage,  AddLanguageRequestCefrLevel cefrLevel)?  $default,) {final _that = this;
switch (_that) {
case _AddLanguageRequest() when $default != null:
return $default(_that.targetLanguage,_that.cefrLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddLanguageRequest implements AddLanguageRequest {
  const _AddLanguageRequest({required this.targetLanguage, required this.cefrLevel});
  factory _AddLanguageRequest.fromJson(Map<String, dynamic> json) => _$AddLanguageRequestFromJson(json);

@override final  String targetLanguage;
@override final  AddLanguageRequestCefrLevel cefrLevel;

/// Create a copy of AddLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddLanguageRequestCopyWith<_AddLanguageRequest> get copyWith => __$AddLanguageRequestCopyWithImpl<_AddLanguageRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddLanguageRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddLanguageRequest&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,targetLanguage,cefrLevel);

@override
String toString() {
  return 'AddLanguageRequest(targetLanguage: $targetLanguage, cefrLevel: $cefrLevel)';
}


}

/// @nodoc
abstract mixin class _$AddLanguageRequestCopyWith<$Res> implements $AddLanguageRequestCopyWith<$Res> {
  factory _$AddLanguageRequestCopyWith(_AddLanguageRequest value, $Res Function(_AddLanguageRequest) _then) = __$AddLanguageRequestCopyWithImpl;
@override @useResult
$Res call({
 String targetLanguage, AddLanguageRequestCefrLevel cefrLevel
});




}
/// @nodoc
class __$AddLanguageRequestCopyWithImpl<$Res>
    implements _$AddLanguageRequestCopyWith<$Res> {
  __$AddLanguageRequestCopyWithImpl(this._self, this._then);

  final _AddLanguageRequest _self;
  final $Res Function(_AddLanguageRequest) _then;

/// Create a copy of AddLanguageRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetLanguage = null,Object? cefrLevel = null,}) {
  return _then(_AddLanguageRequest(
targetLanguage: null == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String,cefrLevel: null == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as AddLanguageRequestCefrLevel,
  ));
}


}

// dart format on
