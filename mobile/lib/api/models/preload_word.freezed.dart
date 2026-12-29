// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preload_word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PreloadWord {

 int? get sentenceId; String? get surfaceForm;
/// Create a copy of PreloadWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreloadWordCopyWith<PreloadWord> get copyWith => _$PreloadWordCopyWithImpl<PreloadWord>(this as PreloadWord, _$identity);

  /// Serializes this PreloadWord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreloadWord&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId,surfaceForm);

@override
String toString() {
  return 'PreloadWord(sentenceId: $sentenceId, surfaceForm: $surfaceForm)';
}


}

/// @nodoc
abstract mixin class $PreloadWordCopyWith<$Res>  {
  factory $PreloadWordCopyWith(PreloadWord value, $Res Function(PreloadWord) _then) = _$PreloadWordCopyWithImpl;
@useResult
$Res call({
 int? sentenceId, String? surfaceForm
});




}
/// @nodoc
class _$PreloadWordCopyWithImpl<$Res>
    implements $PreloadWordCopyWith<$Res> {
  _$PreloadWordCopyWithImpl(this._self, this._then);

  final PreloadWord _self;
  final $Res Function(PreloadWord) _then;

/// Create a copy of PreloadWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentenceId = freezed,Object? surfaceForm = freezed,}) {
  return _then(_self.copyWith(
sentenceId: freezed == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int?,surfaceForm: freezed == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PreloadWord].
extension PreloadWordPatterns on PreloadWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreloadWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreloadWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreloadWord value)  $default,){
final _that = this;
switch (_that) {
case _PreloadWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreloadWord value)?  $default,){
final _that = this;
switch (_that) {
case _PreloadWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? sentenceId,  String? surfaceForm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreloadWord() when $default != null:
return $default(_that.sentenceId,_that.surfaceForm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? sentenceId,  String? surfaceForm)  $default,) {final _that = this;
switch (_that) {
case _PreloadWord():
return $default(_that.sentenceId,_that.surfaceForm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? sentenceId,  String? surfaceForm)?  $default,) {final _that = this;
switch (_that) {
case _PreloadWord() when $default != null:
return $default(_that.sentenceId,_that.surfaceForm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreloadWord implements PreloadWord {
  const _PreloadWord({this.sentenceId, this.surfaceForm});
  factory _PreloadWord.fromJson(Map<String, dynamic> json) => _$PreloadWordFromJson(json);

@override final  int? sentenceId;
@override final  String? surfaceForm;

/// Create a copy of PreloadWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreloadWordCopyWith<_PreloadWord> get copyWith => __$PreloadWordCopyWithImpl<_PreloadWord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreloadWordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreloadWord&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId,surfaceForm);

@override
String toString() {
  return 'PreloadWord(sentenceId: $sentenceId, surfaceForm: $surfaceForm)';
}


}

/// @nodoc
abstract mixin class _$PreloadWordCopyWith<$Res> implements $PreloadWordCopyWith<$Res> {
  factory _$PreloadWordCopyWith(_PreloadWord value, $Res Function(_PreloadWord) _then) = __$PreloadWordCopyWithImpl;
@override @useResult
$Res call({
 int? sentenceId, String? surfaceForm
});




}
/// @nodoc
class __$PreloadWordCopyWithImpl<$Res>
    implements _$PreloadWordCopyWith<$Res> {
  __$PreloadWordCopyWithImpl(this._self, this._then);

  final _PreloadWord _self;
  final $Res Function(_PreloadWord) _then;

/// Create a copy of PreloadWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentenceId = freezed,Object? surfaceForm = freezed,}) {
  return _then(_PreloadWord(
sentenceId: freezed == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int?,surfaceForm: freezed == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
