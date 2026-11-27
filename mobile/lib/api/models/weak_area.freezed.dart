// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weak_area.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WeakArea {

 String? get category; int? get count;
/// Create a copy of WeakArea
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeakAreaCopyWith<WeakArea> get copyWith => _$WeakAreaCopyWithImpl<WeakArea>(this as WeakArea, _$identity);

  /// Serializes this WeakArea to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeakArea&&(identical(other.category, category) || other.category == category)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,category,count);

@override
String toString() {
  return 'WeakArea(category: $category, count: $count)';
}


}

/// @nodoc
abstract mixin class $WeakAreaCopyWith<$Res>  {
  factory $WeakAreaCopyWith(WeakArea value, $Res Function(WeakArea) _then) = _$WeakAreaCopyWithImpl;
@useResult
$Res call({
 String? category, int? count
});




}
/// @nodoc
class _$WeakAreaCopyWithImpl<$Res>
    implements $WeakAreaCopyWith<$Res> {
  _$WeakAreaCopyWithImpl(this._self, this._then);

  final WeakArea _self;
  final $Res Function(WeakArea) _then;

/// Create a copy of WeakArea
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = freezed,Object? count = freezed,}) {
  return _then(_self.copyWith(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WeakArea].
extension WeakAreaPatterns on WeakArea {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeakArea value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeakArea() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeakArea value)  $default,){
final _that = this;
switch (_that) {
case _WeakArea():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeakArea value)?  $default,){
final _that = this;
switch (_that) {
case _WeakArea() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? category,  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeakArea() when $default != null:
return $default(_that.category,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? category,  int? count)  $default,) {final _that = this;
switch (_that) {
case _WeakArea():
return $default(_that.category,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? category,  int? count)?  $default,) {final _that = this;
switch (_that) {
case _WeakArea() when $default != null:
return $default(_that.category,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeakArea implements WeakArea {
  const _WeakArea({this.category, this.count});
  factory _WeakArea.fromJson(Map<String, dynamic> json) => _$WeakAreaFromJson(json);

@override final  String? category;
@override final  int? count;

/// Create a copy of WeakArea
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeakAreaCopyWith<_WeakArea> get copyWith => __$WeakAreaCopyWithImpl<_WeakArea>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeakAreaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeakArea&&(identical(other.category, category) || other.category == category)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,category,count);

@override
String toString() {
  return 'WeakArea(category: $category, count: $count)';
}


}

/// @nodoc
abstract mixin class _$WeakAreaCopyWith<$Res> implements $WeakAreaCopyWith<$Res> {
  factory _$WeakAreaCopyWith(_WeakArea value, $Res Function(_WeakArea) _then) = __$WeakAreaCopyWithImpl;
@override @useResult
$Res call({
 String? category, int? count
});




}
/// @nodoc
class __$WeakAreaCopyWithImpl<$Res>
    implements _$WeakAreaCopyWith<$Res> {
  __$WeakAreaCopyWithImpl(this._self, this._then);

  final _WeakArea _self;
  final $Res Function(_WeakArea) _then;

/// Create a copy of WeakArea
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = freezed,Object? count = freezed,}) {
  return _then(_WeakArea(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
