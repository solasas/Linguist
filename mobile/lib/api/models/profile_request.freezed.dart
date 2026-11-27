// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileRequest {

 String get explanationLanguage; List<String> get interests; int get dailyGoalMinutes; String? get interfaceLanguage; String? get displayName;
/// Create a copy of ProfileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileRequestCopyWith<ProfileRequest> get copyWith => _$ProfileRequestCopyWithImpl<ProfileRequest>(this as ProfileRequest, _$identity);

  /// Serializes this ProfileRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileRequest&&(identical(other.explanationLanguage, explanationLanguage) || other.explanationLanguage == explanationLanguage)&&const DeepCollectionEquality().equals(other.interests, interests)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.interfaceLanguage, interfaceLanguage) || other.interfaceLanguage == interfaceLanguage)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,explanationLanguage,const DeepCollectionEquality().hash(interests),dailyGoalMinutes,interfaceLanguage,displayName);

@override
String toString() {
  return 'ProfileRequest(explanationLanguage: $explanationLanguage, interests: $interests, dailyGoalMinutes: $dailyGoalMinutes, interfaceLanguage: $interfaceLanguage, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class $ProfileRequestCopyWith<$Res>  {
  factory $ProfileRequestCopyWith(ProfileRequest value, $Res Function(ProfileRequest) _then) = _$ProfileRequestCopyWithImpl;
@useResult
$Res call({
 String explanationLanguage, List<String> interests, int dailyGoalMinutes, String? interfaceLanguage, String? displayName
});




}
/// @nodoc
class _$ProfileRequestCopyWithImpl<$Res>
    implements $ProfileRequestCopyWith<$Res> {
  _$ProfileRequestCopyWithImpl(this._self, this._then);

  final ProfileRequest _self;
  final $Res Function(ProfileRequest) _then;

/// Create a copy of ProfileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? explanationLanguage = null,Object? interests = null,Object? dailyGoalMinutes = null,Object? interfaceLanguage = freezed,Object? displayName = freezed,}) {
  return _then(_self.copyWith(
explanationLanguage: null == explanationLanguage ? _self.explanationLanguage : explanationLanguage // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,dailyGoalMinutes: null == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int,interfaceLanguage: freezed == interfaceLanguage ? _self.interfaceLanguage : interfaceLanguage // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileRequest].
extension ProfileRequestPatterns on ProfileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProfileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String explanationLanguage,  List<String> interests,  int dailyGoalMinutes,  String? interfaceLanguage,  String? displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileRequest() when $default != null:
return $default(_that.explanationLanguage,_that.interests,_that.dailyGoalMinutes,_that.interfaceLanguage,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String explanationLanguage,  List<String> interests,  int dailyGoalMinutes,  String? interfaceLanguage,  String? displayName)  $default,) {final _that = this;
switch (_that) {
case _ProfileRequest():
return $default(_that.explanationLanguage,_that.interests,_that.dailyGoalMinutes,_that.interfaceLanguage,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String explanationLanguage,  List<String> interests,  int dailyGoalMinutes,  String? interfaceLanguage,  String? displayName)?  $default,) {final _that = this;
switch (_that) {
case _ProfileRequest() when $default != null:
return $default(_that.explanationLanguage,_that.interests,_that.dailyGoalMinutes,_that.interfaceLanguage,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileRequest implements ProfileRequest {
  const _ProfileRequest({required this.explanationLanguage, required final  List<String> interests, required this.dailyGoalMinutes, this.interfaceLanguage, this.displayName}): _interests = interests;
  factory _ProfileRequest.fromJson(Map<String, dynamic> json) => _$ProfileRequestFromJson(json);

@override final  String explanationLanguage;
 final  List<String> _interests;
@override List<String> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

@override final  int dailyGoalMinutes;
@override final  String? interfaceLanguage;
@override final  String? displayName;

/// Create a copy of ProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileRequestCopyWith<_ProfileRequest> get copyWith => __$ProfileRequestCopyWithImpl<_ProfileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileRequest&&(identical(other.explanationLanguage, explanationLanguage) || other.explanationLanguage == explanationLanguage)&&const DeepCollectionEquality().equals(other._interests, _interests)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.interfaceLanguage, interfaceLanguage) || other.interfaceLanguage == interfaceLanguage)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,explanationLanguage,const DeepCollectionEquality().hash(_interests),dailyGoalMinutes,interfaceLanguage,displayName);

@override
String toString() {
  return 'ProfileRequest(explanationLanguage: $explanationLanguage, interests: $interests, dailyGoalMinutes: $dailyGoalMinutes, interfaceLanguage: $interfaceLanguage, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$ProfileRequestCopyWith<$Res> implements $ProfileRequestCopyWith<$Res> {
  factory _$ProfileRequestCopyWith(_ProfileRequest value, $Res Function(_ProfileRequest) _then) = __$ProfileRequestCopyWithImpl;
@override @useResult
$Res call({
 String explanationLanguage, List<String> interests, int dailyGoalMinutes, String? interfaceLanguage, String? displayName
});




}
/// @nodoc
class __$ProfileRequestCopyWithImpl<$Res>
    implements _$ProfileRequestCopyWith<$Res> {
  __$ProfileRequestCopyWithImpl(this._self, this._then);

  final _ProfileRequest _self;
  final $Res Function(_ProfileRequest) _then;

/// Create a copy of ProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? explanationLanguage = null,Object? interests = null,Object? dailyGoalMinutes = null,Object? interfaceLanguage = freezed,Object? displayName = freezed,}) {
  return _then(_ProfileRequest(
explanationLanguage: null == explanationLanguage ? _self.explanationLanguage : explanationLanguage // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,dailyGoalMinutes: null == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int,interfaceLanguage: freezed == interfaceLanguage ? _self.interfaceLanguage : interfaceLanguage // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
