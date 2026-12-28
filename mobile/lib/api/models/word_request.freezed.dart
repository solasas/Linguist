// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WordRequest {

 String get surfaceForm; int get sentenceId; String? get easierKey;
/// Create a copy of WordRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordRequestCopyWith<WordRequest> get copyWith => _$WordRequestCopyWithImpl<WordRequest>(this as WordRequest, _$identity);

  /// Serializes this WordRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordRequest&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm)&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.easierKey, easierKey) || other.easierKey == easierKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,surfaceForm,sentenceId,easierKey);

@override
String toString() {
  return 'WordRequest(surfaceForm: $surfaceForm, sentenceId: $sentenceId, easierKey: $easierKey)';
}


}

/// @nodoc
abstract mixin class $WordRequestCopyWith<$Res>  {
  factory $WordRequestCopyWith(WordRequest value, $Res Function(WordRequest) _then) = _$WordRequestCopyWithImpl;
@useResult
$Res call({
 String surfaceForm, int sentenceId, String? easierKey
});




}
/// @nodoc
class _$WordRequestCopyWithImpl<$Res>
    implements $WordRequestCopyWith<$Res> {
  _$WordRequestCopyWithImpl(this._self, this._then);

  final WordRequest _self;
  final $Res Function(WordRequest) _then;

/// Create a copy of WordRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? surfaceForm = null,Object? sentenceId = null,Object? easierKey = freezed,}) {
  return _then(_self.copyWith(
surfaceForm: null == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String,sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,easierKey: freezed == easierKey ? _self.easierKey : easierKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WordRequest].
extension WordRequestPatterns on WordRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordRequest value)  $default,){
final _that = this;
switch (_that) {
case _WordRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WordRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String surfaceForm,  int sentenceId,  String? easierKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordRequest() when $default != null:
return $default(_that.surfaceForm,_that.sentenceId,_that.easierKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String surfaceForm,  int sentenceId,  String? easierKey)  $default,) {final _that = this;
switch (_that) {
case _WordRequest():
return $default(_that.surfaceForm,_that.sentenceId,_that.easierKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String surfaceForm,  int sentenceId,  String? easierKey)?  $default,) {final _that = this;
switch (_that) {
case _WordRequest() when $default != null:
return $default(_that.surfaceForm,_that.sentenceId,_that.easierKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordRequest implements WordRequest {
  const _WordRequest({required this.surfaceForm, required this.sentenceId, this.easierKey});
  factory _WordRequest.fromJson(Map<String, dynamic> json) => _$WordRequestFromJson(json);

@override final  String surfaceForm;
@override final  int sentenceId;
@override final  String? easierKey;

/// Create a copy of WordRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordRequestCopyWith<_WordRequest> get copyWith => __$WordRequestCopyWithImpl<_WordRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordRequest&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm)&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.easierKey, easierKey) || other.easierKey == easierKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,surfaceForm,sentenceId,easierKey);

@override
String toString() {
  return 'WordRequest(surfaceForm: $surfaceForm, sentenceId: $sentenceId, easierKey: $easierKey)';
}


}

/// @nodoc
abstract mixin class _$WordRequestCopyWith<$Res> implements $WordRequestCopyWith<$Res> {
  factory _$WordRequestCopyWith(_WordRequest value, $Res Function(_WordRequest) _then) = __$WordRequestCopyWithImpl;
@override @useResult
$Res call({
 String surfaceForm, int sentenceId, String? easierKey
});




}
/// @nodoc
class __$WordRequestCopyWithImpl<$Res>
    implements _$WordRequestCopyWith<$Res> {
  __$WordRequestCopyWithImpl(this._self, this._then);

  final _WordRequest _self;
  final $Res Function(_WordRequest) _then;

/// Create a copy of WordRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? surfaceForm = null,Object? sentenceId = null,Object? easierKey = freezed,}) {
  return _then(_WordRequest(
surfaceForm: null == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String,sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,easierKey: freezed == easierKey ? _self.easierKey : easierKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
