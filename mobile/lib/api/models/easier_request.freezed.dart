// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'easier_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EasierRequest {

 List<int> get sentenceIds;
/// Create a copy of EasierRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EasierRequestCopyWith<EasierRequest> get copyWith => _$EasierRequestCopyWithImpl<EasierRequest>(this as EasierRequest, _$identity);

  /// Serializes this EasierRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EasierRequest&&const DeepCollectionEquality().equals(other.sentenceIds, sentenceIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sentenceIds));

@override
String toString() {
  return 'EasierRequest(sentenceIds: $sentenceIds)';
}


}

/// @nodoc
abstract mixin class $EasierRequestCopyWith<$Res>  {
  factory $EasierRequestCopyWith(EasierRequest value, $Res Function(EasierRequest) _then) = _$EasierRequestCopyWithImpl;
@useResult
$Res call({
 List<int> sentenceIds
});




}
/// @nodoc
class _$EasierRequestCopyWithImpl<$Res>
    implements $EasierRequestCopyWith<$Res> {
  _$EasierRequestCopyWithImpl(this._self, this._then);

  final EasierRequest _self;
  final $Res Function(EasierRequest) _then;

/// Create a copy of EasierRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentenceIds = null,}) {
  return _then(_self.copyWith(
sentenceIds: null == sentenceIds ? _self.sentenceIds : sentenceIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [EasierRequest].
extension EasierRequestPatterns on EasierRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EasierRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EasierRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EasierRequest value)  $default,){
final _that = this;
switch (_that) {
case _EasierRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EasierRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EasierRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> sentenceIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EasierRequest() when $default != null:
return $default(_that.sentenceIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> sentenceIds)  $default,) {final _that = this;
switch (_that) {
case _EasierRequest():
return $default(_that.sentenceIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> sentenceIds)?  $default,) {final _that = this;
switch (_that) {
case _EasierRequest() when $default != null:
return $default(_that.sentenceIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EasierRequest implements EasierRequest {
  const _EasierRequest({required final  List<int> sentenceIds}): _sentenceIds = sentenceIds;
  factory _EasierRequest.fromJson(Map<String, dynamic> json) => _$EasierRequestFromJson(json);

 final  List<int> _sentenceIds;
@override List<int> get sentenceIds {
  if (_sentenceIds is EqualUnmodifiableListView) return _sentenceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sentenceIds);
}


/// Create a copy of EasierRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EasierRequestCopyWith<_EasierRequest> get copyWith => __$EasierRequestCopyWithImpl<_EasierRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EasierRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EasierRequest&&const DeepCollectionEquality().equals(other._sentenceIds, _sentenceIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sentenceIds));

@override
String toString() {
  return 'EasierRequest(sentenceIds: $sentenceIds)';
}


}

/// @nodoc
abstract mixin class _$EasierRequestCopyWith<$Res> implements $EasierRequestCopyWith<$Res> {
  factory _$EasierRequestCopyWith(_EasierRequest value, $Res Function(_EasierRequest) _then) = __$EasierRequestCopyWithImpl;
@override @useResult
$Res call({
 List<int> sentenceIds
});




}
/// @nodoc
class __$EasierRequestCopyWithImpl<$Res>
    implements _$EasierRequestCopyWith<$Res> {
  __$EasierRequestCopyWithImpl(this._self, this._then);

  final _EasierRequest _self;
  final $Res Function(_EasierRequest) _then;

/// Create a copy of EasierRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentenceIds = null,}) {
  return _then(_EasierRequest(
sentenceIds: null == sentenceIds ? _self._sentenceIds : sentenceIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
