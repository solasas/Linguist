// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'explain_sentence_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExplainSentenceRequest {

 int get sentenceId;
/// Create a copy of ExplainSentenceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplainSentenceRequestCopyWith<ExplainSentenceRequest> get copyWith => _$ExplainSentenceRequestCopyWithImpl<ExplainSentenceRequest>(this as ExplainSentenceRequest, _$identity);

  /// Serializes this ExplainSentenceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplainSentenceRequest&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId);

@override
String toString() {
  return 'ExplainSentenceRequest(sentenceId: $sentenceId)';
}


}

/// @nodoc
abstract mixin class $ExplainSentenceRequestCopyWith<$Res>  {
  factory $ExplainSentenceRequestCopyWith(ExplainSentenceRequest value, $Res Function(ExplainSentenceRequest) _then) = _$ExplainSentenceRequestCopyWithImpl;
@useResult
$Res call({
 int sentenceId
});




}
/// @nodoc
class _$ExplainSentenceRequestCopyWithImpl<$Res>
    implements $ExplainSentenceRequestCopyWith<$Res> {
  _$ExplainSentenceRequestCopyWithImpl(this._self, this._then);

  final ExplainSentenceRequest _self;
  final $Res Function(ExplainSentenceRequest) _then;

/// Create a copy of ExplainSentenceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentenceId = null,}) {
  return _then(_self.copyWith(
sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplainSentenceRequest].
extension ExplainSentenceRequestPatterns on ExplainSentenceRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplainSentenceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplainSentenceRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplainSentenceRequest value)  $default,){
final _that = this;
switch (_that) {
case _ExplainSentenceRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplainSentenceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ExplainSentenceRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sentenceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplainSentenceRequest() when $default != null:
return $default(_that.sentenceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sentenceId)  $default,) {final _that = this;
switch (_that) {
case _ExplainSentenceRequest():
return $default(_that.sentenceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sentenceId)?  $default,) {final _that = this;
switch (_that) {
case _ExplainSentenceRequest() when $default != null:
return $default(_that.sentenceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplainSentenceRequest implements ExplainSentenceRequest {
  const _ExplainSentenceRequest({required this.sentenceId});
  factory _ExplainSentenceRequest.fromJson(Map<String, dynamic> json) => _$ExplainSentenceRequestFromJson(json);

@override final  int sentenceId;

/// Create a copy of ExplainSentenceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplainSentenceRequestCopyWith<_ExplainSentenceRequest> get copyWith => __$ExplainSentenceRequestCopyWithImpl<_ExplainSentenceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplainSentenceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplainSentenceRequest&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId);

@override
String toString() {
  return 'ExplainSentenceRequest(sentenceId: $sentenceId)';
}


}

/// @nodoc
abstract mixin class _$ExplainSentenceRequestCopyWith<$Res> implements $ExplainSentenceRequestCopyWith<$Res> {
  factory _$ExplainSentenceRequestCopyWith(_ExplainSentenceRequest value, $Res Function(_ExplainSentenceRequest) _then) = __$ExplainSentenceRequestCopyWithImpl;
@override @useResult
$Res call({
 int sentenceId
});




}
/// @nodoc
class __$ExplainSentenceRequestCopyWithImpl<$Res>
    implements _$ExplainSentenceRequestCopyWith<$Res> {
  __$ExplainSentenceRequestCopyWithImpl(this._self, this._then);

  final _ExplainSentenceRequest _self;
  final $Res Function(_ExplainSentenceRequest) _then;

/// Create a copy of ExplainSentenceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentenceId = null,}) {
  return _then(_ExplainSentenceRequest(
sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
