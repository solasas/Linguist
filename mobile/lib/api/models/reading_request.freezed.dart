// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingRequest {

 List<int> get seenSentenceIds; List<WordTap> get taps;
/// Create a copy of ReadingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingRequestCopyWith<ReadingRequest> get copyWith => _$ReadingRequestCopyWithImpl<ReadingRequest>(this as ReadingRequest, _$identity);

  /// Serializes this ReadingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingRequest&&const DeepCollectionEquality().equals(other.seenSentenceIds, seenSentenceIds)&&const DeepCollectionEquality().equals(other.taps, taps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(seenSentenceIds),const DeepCollectionEquality().hash(taps));

@override
String toString() {
  return 'ReadingRequest(seenSentenceIds: $seenSentenceIds, taps: $taps)';
}


}

/// @nodoc
abstract mixin class $ReadingRequestCopyWith<$Res>  {
  factory $ReadingRequestCopyWith(ReadingRequest value, $Res Function(ReadingRequest) _then) = _$ReadingRequestCopyWithImpl;
@useResult
$Res call({
 List<int> seenSentenceIds, List<WordTap> taps
});




}
/// @nodoc
class _$ReadingRequestCopyWithImpl<$Res>
    implements $ReadingRequestCopyWith<$Res> {
  _$ReadingRequestCopyWithImpl(this._self, this._then);

  final ReadingRequest _self;
  final $Res Function(ReadingRequest) _then;

/// Create a copy of ReadingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seenSentenceIds = null,Object? taps = null,}) {
  return _then(_self.copyWith(
seenSentenceIds: null == seenSentenceIds ? _self.seenSentenceIds : seenSentenceIds // ignore: cast_nullable_to_non_nullable
as List<int>,taps: null == taps ? _self.taps : taps // ignore: cast_nullable_to_non_nullable
as List<WordTap>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingRequest].
extension ReadingRequestPatterns on ReadingRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReadingRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> seenSentenceIds,  List<WordTap> taps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingRequest() when $default != null:
return $default(_that.seenSentenceIds,_that.taps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> seenSentenceIds,  List<WordTap> taps)  $default,) {final _that = this;
switch (_that) {
case _ReadingRequest():
return $default(_that.seenSentenceIds,_that.taps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> seenSentenceIds,  List<WordTap> taps)?  $default,) {final _that = this;
switch (_that) {
case _ReadingRequest() when $default != null:
return $default(_that.seenSentenceIds,_that.taps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingRequest implements ReadingRequest {
  const _ReadingRequest({required final  List<int> seenSentenceIds, required final  List<WordTap> taps}): _seenSentenceIds = seenSentenceIds,_taps = taps;
  factory _ReadingRequest.fromJson(Map<String, dynamic> json) => _$ReadingRequestFromJson(json);

 final  List<int> _seenSentenceIds;
@override List<int> get seenSentenceIds {
  if (_seenSentenceIds is EqualUnmodifiableListView) return _seenSentenceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seenSentenceIds);
}

 final  List<WordTap> _taps;
@override List<WordTap> get taps {
  if (_taps is EqualUnmodifiableListView) return _taps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_taps);
}


/// Create a copy of ReadingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingRequestCopyWith<_ReadingRequest> get copyWith => __$ReadingRequestCopyWithImpl<_ReadingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingRequest&&const DeepCollectionEquality().equals(other._seenSentenceIds, _seenSentenceIds)&&const DeepCollectionEquality().equals(other._taps, _taps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_seenSentenceIds),const DeepCollectionEquality().hash(_taps));

@override
String toString() {
  return 'ReadingRequest(seenSentenceIds: $seenSentenceIds, taps: $taps)';
}


}

/// @nodoc
abstract mixin class _$ReadingRequestCopyWith<$Res> implements $ReadingRequestCopyWith<$Res> {
  factory _$ReadingRequestCopyWith(_ReadingRequest value, $Res Function(_ReadingRequest) _then) = __$ReadingRequestCopyWithImpl;
@override @useResult
$Res call({
 List<int> seenSentenceIds, List<WordTap> taps
});




}
/// @nodoc
class __$ReadingRequestCopyWithImpl<$Res>
    implements _$ReadingRequestCopyWith<$Res> {
  __$ReadingRequestCopyWithImpl(this._self, this._then);

  final _ReadingRequest _self;
  final $Res Function(_ReadingRequest) _then;

/// Create a copy of ReadingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seenSentenceIds = null,Object? taps = null,}) {
  return _then(_ReadingRequest(
seenSentenceIds: null == seenSentenceIds ? _self._seenSentenceIds : seenSentenceIds // ignore: cast_nullable_to_non_nullable
as List<int>,taps: null == taps ? _self._taps : taps // ignore: cast_nullable_to_non_nullable
as List<WordTap>,
  ));
}


}

// dart format on
