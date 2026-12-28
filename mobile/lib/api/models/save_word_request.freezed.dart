// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_word_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaveWordRequest {

 int get sourceContentItemId; int get sentenceId; String get surfaceForm; int? get vocabularyItemId; String? get lemma; String? get easierKey;
/// Create a copy of SaveWordRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveWordRequestCopyWith<SaveWordRequest> get copyWith => _$SaveWordRequestCopyWithImpl<SaveWordRequest>(this as SaveWordRequest, _$identity);

  /// Serializes this SaveWordRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveWordRequest&&(identical(other.sourceContentItemId, sourceContentItemId) || other.sourceContentItemId == sourceContentItemId)&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm)&&(identical(other.vocabularyItemId, vocabularyItemId) || other.vocabularyItemId == vocabularyItemId)&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.easierKey, easierKey) || other.easierKey == easierKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sourceContentItemId,sentenceId,surfaceForm,vocabularyItemId,lemma,easierKey);

@override
String toString() {
  return 'SaveWordRequest(sourceContentItemId: $sourceContentItemId, sentenceId: $sentenceId, surfaceForm: $surfaceForm, vocabularyItemId: $vocabularyItemId, lemma: $lemma, easierKey: $easierKey)';
}


}

/// @nodoc
abstract mixin class $SaveWordRequestCopyWith<$Res>  {
  factory $SaveWordRequestCopyWith(SaveWordRequest value, $Res Function(SaveWordRequest) _then) = _$SaveWordRequestCopyWithImpl;
@useResult
$Res call({
 int sourceContentItemId, int sentenceId, String surfaceForm, int? vocabularyItemId, String? lemma, String? easierKey
});




}
/// @nodoc
class _$SaveWordRequestCopyWithImpl<$Res>
    implements $SaveWordRequestCopyWith<$Res> {
  _$SaveWordRequestCopyWithImpl(this._self, this._then);

  final SaveWordRequest _self;
  final $Res Function(SaveWordRequest) _then;

/// Create a copy of SaveWordRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceContentItemId = null,Object? sentenceId = null,Object? surfaceForm = null,Object? vocabularyItemId = freezed,Object? lemma = freezed,Object? easierKey = freezed,}) {
  return _then(_self.copyWith(
sourceContentItemId: null == sourceContentItemId ? _self.sourceContentItemId : sourceContentItemId // ignore: cast_nullable_to_non_nullable
as int,sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,surfaceForm: null == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String,vocabularyItemId: freezed == vocabularyItemId ? _self.vocabularyItemId : vocabularyItemId // ignore: cast_nullable_to_non_nullable
as int?,lemma: freezed == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String?,easierKey: freezed == easierKey ? _self.easierKey : easierKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveWordRequest].
extension SaveWordRequestPatterns on SaveWordRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveWordRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveWordRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveWordRequest value)  $default,){
final _that = this;
switch (_that) {
case _SaveWordRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveWordRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SaveWordRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sourceContentItemId,  int sentenceId,  String surfaceForm,  int? vocabularyItemId,  String? lemma,  String? easierKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveWordRequest() when $default != null:
return $default(_that.sourceContentItemId,_that.sentenceId,_that.surfaceForm,_that.vocabularyItemId,_that.lemma,_that.easierKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sourceContentItemId,  int sentenceId,  String surfaceForm,  int? vocabularyItemId,  String? lemma,  String? easierKey)  $default,) {final _that = this;
switch (_that) {
case _SaveWordRequest():
return $default(_that.sourceContentItemId,_that.sentenceId,_that.surfaceForm,_that.vocabularyItemId,_that.lemma,_that.easierKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sourceContentItemId,  int sentenceId,  String surfaceForm,  int? vocabularyItemId,  String? lemma,  String? easierKey)?  $default,) {final _that = this;
switch (_that) {
case _SaveWordRequest() when $default != null:
return $default(_that.sourceContentItemId,_that.sentenceId,_that.surfaceForm,_that.vocabularyItemId,_that.lemma,_that.easierKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveWordRequest implements SaveWordRequest {
  const _SaveWordRequest({required this.sourceContentItemId, required this.sentenceId, required this.surfaceForm, this.vocabularyItemId, this.lemma, this.easierKey});
  factory _SaveWordRequest.fromJson(Map<String, dynamic> json) => _$SaveWordRequestFromJson(json);

@override final  int sourceContentItemId;
@override final  int sentenceId;
@override final  String surfaceForm;
@override final  int? vocabularyItemId;
@override final  String? lemma;
@override final  String? easierKey;

/// Create a copy of SaveWordRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveWordRequestCopyWith<_SaveWordRequest> get copyWith => __$SaveWordRequestCopyWithImpl<_SaveWordRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveWordRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveWordRequest&&(identical(other.sourceContentItemId, sourceContentItemId) || other.sourceContentItemId == sourceContentItemId)&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm)&&(identical(other.vocabularyItemId, vocabularyItemId) || other.vocabularyItemId == vocabularyItemId)&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.easierKey, easierKey) || other.easierKey == easierKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sourceContentItemId,sentenceId,surfaceForm,vocabularyItemId,lemma,easierKey);

@override
String toString() {
  return 'SaveWordRequest(sourceContentItemId: $sourceContentItemId, sentenceId: $sentenceId, surfaceForm: $surfaceForm, vocabularyItemId: $vocabularyItemId, lemma: $lemma, easierKey: $easierKey)';
}


}

/// @nodoc
abstract mixin class _$SaveWordRequestCopyWith<$Res> implements $SaveWordRequestCopyWith<$Res> {
  factory _$SaveWordRequestCopyWith(_SaveWordRequest value, $Res Function(_SaveWordRequest) _then) = __$SaveWordRequestCopyWithImpl;
@override @useResult
$Res call({
 int sourceContentItemId, int sentenceId, String surfaceForm, int? vocabularyItemId, String? lemma, String? easierKey
});




}
/// @nodoc
class __$SaveWordRequestCopyWithImpl<$Res>
    implements _$SaveWordRequestCopyWith<$Res> {
  __$SaveWordRequestCopyWithImpl(this._self, this._then);

  final _SaveWordRequest _self;
  final $Res Function(_SaveWordRequest) _then;

/// Create a copy of SaveWordRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceContentItemId = null,Object? sentenceId = null,Object? surfaceForm = null,Object? vocabularyItemId = freezed,Object? lemma = freezed,Object? easierKey = freezed,}) {
  return _then(_SaveWordRequest(
sourceContentItemId: null == sourceContentItemId ? _self.sourceContentItemId : sourceContentItemId // ignore: cast_nullable_to_non_nullable
as int,sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,surfaceForm: null == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String,vocabularyItemId: freezed == vocabularyItemId ? _self.vocabularyItemId : vocabularyItemId // ignore: cast_nullable_to_non_nullable
as int?,lemma: freezed == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String?,easierKey: freezed == easierKey ? _self.easierKey : easierKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
