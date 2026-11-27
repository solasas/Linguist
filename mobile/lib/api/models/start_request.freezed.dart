// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'start_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StartRequest {

 int? get contentItemId; StartRequestFocusCategory? get focusCategory;
/// Create a copy of StartRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartRequestCopyWith<StartRequest> get copyWith => _$StartRequestCopyWithImpl<StartRequest>(this as StartRequest, _$identity);

  /// Serializes this StartRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartRequest&&(identical(other.contentItemId, contentItemId) || other.contentItemId == contentItemId)&&(identical(other.focusCategory, focusCategory) || other.focusCategory == focusCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contentItemId,focusCategory);

@override
String toString() {
  return 'StartRequest(contentItemId: $contentItemId, focusCategory: $focusCategory)';
}


}

/// @nodoc
abstract mixin class $StartRequestCopyWith<$Res>  {
  factory $StartRequestCopyWith(StartRequest value, $Res Function(StartRequest) _then) = _$StartRequestCopyWithImpl;
@useResult
$Res call({
 int? contentItemId, StartRequestFocusCategory? focusCategory
});




}
/// @nodoc
class _$StartRequestCopyWithImpl<$Res>
    implements $StartRequestCopyWith<$Res> {
  _$StartRequestCopyWithImpl(this._self, this._then);

  final StartRequest _self;
  final $Res Function(StartRequest) _then;

/// Create a copy of StartRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contentItemId = freezed,Object? focusCategory = freezed,}) {
  return _then(_self.copyWith(
contentItemId: freezed == contentItemId ? _self.contentItemId : contentItemId // ignore: cast_nullable_to_non_nullable
as int?,focusCategory: freezed == focusCategory ? _self.focusCategory : focusCategory // ignore: cast_nullable_to_non_nullable
as StartRequestFocusCategory?,
  ));
}

}


/// Adds pattern-matching-related methods to [StartRequest].
extension StartRequestPatterns on StartRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartRequest value)  $default,){
final _that = this;
switch (_that) {
case _StartRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartRequest value)?  $default,){
final _that = this;
switch (_that) {
case _StartRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? contentItemId,  StartRequestFocusCategory? focusCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartRequest() when $default != null:
return $default(_that.contentItemId,_that.focusCategory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? contentItemId,  StartRequestFocusCategory? focusCategory)  $default,) {final _that = this;
switch (_that) {
case _StartRequest():
return $default(_that.contentItemId,_that.focusCategory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? contentItemId,  StartRequestFocusCategory? focusCategory)?  $default,) {final _that = this;
switch (_that) {
case _StartRequest() when $default != null:
return $default(_that.contentItemId,_that.focusCategory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartRequest implements StartRequest {
  const _StartRequest({this.contentItemId, this.focusCategory});
  factory _StartRequest.fromJson(Map<String, dynamic> json) => _$StartRequestFromJson(json);

@override final  int? contentItemId;
@override final  StartRequestFocusCategory? focusCategory;

/// Create a copy of StartRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartRequestCopyWith<_StartRequest> get copyWith => __$StartRequestCopyWithImpl<_StartRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartRequest&&(identical(other.contentItemId, contentItemId) || other.contentItemId == contentItemId)&&(identical(other.focusCategory, focusCategory) || other.focusCategory == focusCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contentItemId,focusCategory);

@override
String toString() {
  return 'StartRequest(contentItemId: $contentItemId, focusCategory: $focusCategory)';
}


}

/// @nodoc
abstract mixin class _$StartRequestCopyWith<$Res> implements $StartRequestCopyWith<$Res> {
  factory _$StartRequestCopyWith(_StartRequest value, $Res Function(_StartRequest) _then) = __$StartRequestCopyWithImpl;
@override @useResult
$Res call({
 int? contentItemId, StartRequestFocusCategory? focusCategory
});




}
/// @nodoc
class __$StartRequestCopyWithImpl<$Res>
    implements _$StartRequestCopyWith<$Res> {
  __$StartRequestCopyWithImpl(this._self, this._then);

  final _StartRequest _self;
  final $Res Function(_StartRequest) _then;

/// Create a copy of StartRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contentItemId = freezed,Object? focusCategory = freezed,}) {
  return _then(_StartRequest(
contentItemId: freezed == contentItemId ? _self.contentItemId : contentItemId // ignore: cast_nullable_to_non_nullable
as int?,focusCategory: freezed == focusCategory ? _self.focusCategory : focusCategory // ignore: cast_nullable_to_non_nullable
as StartRequestFocusCategory?,
  ));
}


}

// dart format on
