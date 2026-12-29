// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_version_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoryVersionList {

 List<StoryVersion>? get versions;
/// Create a copy of StoryVersionList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryVersionListCopyWith<StoryVersionList> get copyWith => _$StoryVersionListCopyWithImpl<StoryVersionList>(this as StoryVersionList, _$identity);

  /// Serializes this StoryVersionList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryVersionList&&const DeepCollectionEquality().equals(other.versions, versions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(versions));

@override
String toString() {
  return 'StoryVersionList(versions: $versions)';
}


}

/// @nodoc
abstract mixin class $StoryVersionListCopyWith<$Res>  {
  factory $StoryVersionListCopyWith(StoryVersionList value, $Res Function(StoryVersionList) _then) = _$StoryVersionListCopyWithImpl;
@useResult
$Res call({
 List<StoryVersion>? versions
});




}
/// @nodoc
class _$StoryVersionListCopyWithImpl<$Res>
    implements $StoryVersionListCopyWith<$Res> {
  _$StoryVersionListCopyWithImpl(this._self, this._then);

  final StoryVersionList _self;
  final $Res Function(StoryVersionList) _then;

/// Create a copy of StoryVersionList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? versions = freezed,}) {
  return _then(_self.copyWith(
versions: freezed == versions ? _self.versions : versions // ignore: cast_nullable_to_non_nullable
as List<StoryVersion>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryVersionList].
extension StoryVersionListPatterns on StoryVersionList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryVersionList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryVersionList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryVersionList value)  $default,){
final _that = this;
switch (_that) {
case _StoryVersionList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryVersionList value)?  $default,){
final _that = this;
switch (_that) {
case _StoryVersionList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StoryVersion>? versions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryVersionList() when $default != null:
return $default(_that.versions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StoryVersion>? versions)  $default,) {final _that = this;
switch (_that) {
case _StoryVersionList():
return $default(_that.versions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StoryVersion>? versions)?  $default,) {final _that = this;
switch (_that) {
case _StoryVersionList() when $default != null:
return $default(_that.versions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryVersionList implements StoryVersionList {
  const _StoryVersionList({final  List<StoryVersion>? versions}): _versions = versions;
  factory _StoryVersionList.fromJson(Map<String, dynamic> json) => _$StoryVersionListFromJson(json);

 final  List<StoryVersion>? _versions;
@override List<StoryVersion>? get versions {
  final value = _versions;
  if (value == null) return null;
  if (_versions is EqualUnmodifiableListView) return _versions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of StoryVersionList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryVersionListCopyWith<_StoryVersionList> get copyWith => __$StoryVersionListCopyWithImpl<_StoryVersionList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryVersionListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryVersionList&&const DeepCollectionEquality().equals(other._versions, _versions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_versions));

@override
String toString() {
  return 'StoryVersionList(versions: $versions)';
}


}

/// @nodoc
abstract mixin class _$StoryVersionListCopyWith<$Res> implements $StoryVersionListCopyWith<$Res> {
  factory _$StoryVersionListCopyWith(_StoryVersionList value, $Res Function(_StoryVersionList) _then) = __$StoryVersionListCopyWithImpl;
@override @useResult
$Res call({
 List<StoryVersion>? versions
});




}
/// @nodoc
class __$StoryVersionListCopyWithImpl<$Res>
    implements _$StoryVersionListCopyWith<$Res> {
  __$StoryVersionListCopyWithImpl(this._self, this._then);

  final _StoryVersionList _self;
  final $Res Function(_StoryVersionList) _then;

/// Create a copy of StoryVersionList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? versions = freezed,}) {
  return _then(_StoryVersionList(
versions: freezed == versions ? _self._versions : versions // ignore: cast_nullable_to_non_nullable
as List<StoryVersion>?,
  ));
}


}

// dart format on
