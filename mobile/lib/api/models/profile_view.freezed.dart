// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileView {

 String? get explanationLanguage; String? get interfaceLanguage; List<String>? get interests; int? get dailyGoalMinutes; bool? get personalized; String? get displayName; bool? get shareTaps;
/// Create a copy of ProfileView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileViewCopyWith<ProfileView> get copyWith => _$ProfileViewCopyWithImpl<ProfileView>(this as ProfileView, _$identity);

  /// Serializes this ProfileView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileView&&(identical(other.explanationLanguage, explanationLanguage) || other.explanationLanguage == explanationLanguage)&&(identical(other.interfaceLanguage, interfaceLanguage) || other.interfaceLanguage == interfaceLanguage)&&const DeepCollectionEquality().equals(other.interests, interests)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.personalized, personalized) || other.personalized == personalized)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.shareTaps, shareTaps) || other.shareTaps == shareTaps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,explanationLanguage,interfaceLanguage,const DeepCollectionEquality().hash(interests),dailyGoalMinutes,personalized,displayName,shareTaps);

@override
String toString() {
  return 'ProfileView(explanationLanguage: $explanationLanguage, interfaceLanguage: $interfaceLanguage, interests: $interests, dailyGoalMinutes: $dailyGoalMinutes, personalized: $personalized, displayName: $displayName, shareTaps: $shareTaps)';
}


}

/// @nodoc
abstract mixin class $ProfileViewCopyWith<$Res>  {
  factory $ProfileViewCopyWith(ProfileView value, $Res Function(ProfileView) _then) = _$ProfileViewCopyWithImpl;
@useResult
$Res call({
 String? explanationLanguage, String? interfaceLanguage, List<String>? interests, int? dailyGoalMinutes, bool? personalized, String? displayName, bool? shareTaps
});




}
/// @nodoc
class _$ProfileViewCopyWithImpl<$Res>
    implements $ProfileViewCopyWith<$Res> {
  _$ProfileViewCopyWithImpl(this._self, this._then);

  final ProfileView _self;
  final $Res Function(ProfileView) _then;

/// Create a copy of ProfileView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? explanationLanguage = freezed,Object? interfaceLanguage = freezed,Object? interests = freezed,Object? dailyGoalMinutes = freezed,Object? personalized = freezed,Object? displayName = freezed,Object? shareTaps = freezed,}) {
  return _then(_self.copyWith(
explanationLanguage: freezed == explanationLanguage ? _self.explanationLanguage : explanationLanguage // ignore: cast_nullable_to_non_nullable
as String?,interfaceLanguage: freezed == interfaceLanguage ? _self.interfaceLanguage : interfaceLanguage // ignore: cast_nullable_to_non_nullable
as String?,interests: freezed == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>?,dailyGoalMinutes: freezed == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,personalized: freezed == personalized ? _self.personalized : personalized // ignore: cast_nullable_to_non_nullable
as bool?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,shareTaps: freezed == shareTaps ? _self.shareTaps : shareTaps // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileView].
extension ProfileViewPatterns on ProfileView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileView value)  $default,){
final _that = this;
switch (_that) {
case _ProfileView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileView value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? explanationLanguage,  String? interfaceLanguage,  List<String>? interests,  int? dailyGoalMinutes,  bool? personalized,  String? displayName,  bool? shareTaps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileView() when $default != null:
return $default(_that.explanationLanguage,_that.interfaceLanguage,_that.interests,_that.dailyGoalMinutes,_that.personalized,_that.displayName,_that.shareTaps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? explanationLanguage,  String? interfaceLanguage,  List<String>? interests,  int? dailyGoalMinutes,  bool? personalized,  String? displayName,  bool? shareTaps)  $default,) {final _that = this;
switch (_that) {
case _ProfileView():
return $default(_that.explanationLanguage,_that.interfaceLanguage,_that.interests,_that.dailyGoalMinutes,_that.personalized,_that.displayName,_that.shareTaps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? explanationLanguage,  String? interfaceLanguage,  List<String>? interests,  int? dailyGoalMinutes,  bool? personalized,  String? displayName,  bool? shareTaps)?  $default,) {final _that = this;
switch (_that) {
case _ProfileView() when $default != null:
return $default(_that.explanationLanguage,_that.interfaceLanguage,_that.interests,_that.dailyGoalMinutes,_that.personalized,_that.displayName,_that.shareTaps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileView implements ProfileView {
  const _ProfileView({this.explanationLanguage, this.interfaceLanguage, final  List<String>? interests, this.dailyGoalMinutes, this.personalized, this.displayName, this.shareTaps}): _interests = interests;
  factory _ProfileView.fromJson(Map<String, dynamic> json) => _$ProfileViewFromJson(json);

@override final  String? explanationLanguage;
@override final  String? interfaceLanguage;
 final  List<String>? _interests;
@override List<String>? get interests {
  final value = _interests;
  if (value == null) return null;
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? dailyGoalMinutes;
@override final  bool? personalized;
@override final  String? displayName;
@override final  bool? shareTaps;

/// Create a copy of ProfileView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileViewCopyWith<_ProfileView> get copyWith => __$ProfileViewCopyWithImpl<_ProfileView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileView&&(identical(other.explanationLanguage, explanationLanguage) || other.explanationLanguage == explanationLanguage)&&(identical(other.interfaceLanguage, interfaceLanguage) || other.interfaceLanguage == interfaceLanguage)&&const DeepCollectionEquality().equals(other._interests, _interests)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.personalized, personalized) || other.personalized == personalized)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.shareTaps, shareTaps) || other.shareTaps == shareTaps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,explanationLanguage,interfaceLanguage,const DeepCollectionEquality().hash(_interests),dailyGoalMinutes,personalized,displayName,shareTaps);

@override
String toString() {
  return 'ProfileView(explanationLanguage: $explanationLanguage, interfaceLanguage: $interfaceLanguage, interests: $interests, dailyGoalMinutes: $dailyGoalMinutes, personalized: $personalized, displayName: $displayName, shareTaps: $shareTaps)';
}


}

/// @nodoc
abstract mixin class _$ProfileViewCopyWith<$Res> implements $ProfileViewCopyWith<$Res> {
  factory _$ProfileViewCopyWith(_ProfileView value, $Res Function(_ProfileView) _then) = __$ProfileViewCopyWithImpl;
@override @useResult
$Res call({
 String? explanationLanguage, String? interfaceLanguage, List<String>? interests, int? dailyGoalMinutes, bool? personalized, String? displayName, bool? shareTaps
});




}
/// @nodoc
class __$ProfileViewCopyWithImpl<$Res>
    implements _$ProfileViewCopyWith<$Res> {
  __$ProfileViewCopyWithImpl(this._self, this._then);

  final _ProfileView _self;
  final $Res Function(_ProfileView) _then;

/// Create a copy of ProfileView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? explanationLanguage = freezed,Object? interfaceLanguage = freezed,Object? interests = freezed,Object? dailyGoalMinutes = freezed,Object? personalized = freezed,Object? displayName = freezed,Object? shareTaps = freezed,}) {
  return _then(_ProfileView(
explanationLanguage: freezed == explanationLanguage ? _self.explanationLanguage : explanationLanguage // ignore: cast_nullable_to_non_nullable
as String?,interfaceLanguage: freezed == interfaceLanguage ? _self.interfaceLanguage : interfaceLanguage // ignore: cast_nullable_to_non_nullable
as String?,interests: freezed == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>?,dailyGoalMinutes: freezed == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,personalized: freezed == personalized ? _self.personalized : personalized // ignore: cast_nullable_to_non_nullable
as bool?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,shareTaps: freezed == shareTaps ? _self.shareTaps : shareTaps // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
