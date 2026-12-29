// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_tap.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WordTap {

 int get sentenceId; String get surfaceForm;
/// Create a copy of WordTap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordTapCopyWith<WordTap> get copyWith => _$WordTapCopyWithImpl<WordTap>(this as WordTap, _$identity);

  /// Serializes this WordTap to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordTap&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId,surfaceForm);

@override
String toString() {
  return 'WordTap(sentenceId: $sentenceId, surfaceForm: $surfaceForm)';
}


}

/// @nodoc
abstract mixin class $WordTapCopyWith<$Res>  {
  factory $WordTapCopyWith(WordTap value, $Res Function(WordTap) _then) = _$WordTapCopyWithImpl;
@useResult
$Res call({
 int sentenceId, String surfaceForm
});




}
/// @nodoc
class _$WordTapCopyWithImpl<$Res>
    implements $WordTapCopyWith<$Res> {
  _$WordTapCopyWithImpl(this._self, this._then);

  final WordTap _self;
  final $Res Function(WordTap) _then;

/// Create a copy of WordTap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentenceId = null,Object? surfaceForm = null,}) {
  return _then(_self.copyWith(
sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,surfaceForm: null == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WordTap].
extension WordTapPatterns on WordTap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordTap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordTap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordTap value)  $default,){
final _that = this;
switch (_that) {
case _WordTap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordTap value)?  $default,){
final _that = this;
switch (_that) {
case _WordTap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sentenceId,  String surfaceForm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordTap() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sentenceId,  String surfaceForm)  $default,) {final _that = this;
switch (_that) {
case _WordTap():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sentenceId,  String surfaceForm)?  $default,) {final _that = this;
switch (_that) {
case _WordTap() when $default != null:
return $default(_that.sentenceId,_that.surfaceForm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordTap implements WordTap {
  const _WordTap({required this.sentenceId, required this.surfaceForm});
  factory _WordTap.fromJson(Map<String, dynamic> json) => _$WordTapFromJson(json);

@override final  int sentenceId;
@override final  String surfaceForm;

/// Create a copy of WordTap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordTapCopyWith<_WordTap> get copyWith => __$WordTapCopyWithImpl<_WordTap>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordTapToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordTap&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.surfaceForm, surfaceForm) || other.surfaceForm == surfaceForm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId,surfaceForm);

@override
String toString() {
  return 'WordTap(sentenceId: $sentenceId, surfaceForm: $surfaceForm)';
}


}

/// @nodoc
abstract mixin class _$WordTapCopyWith<$Res> implements $WordTapCopyWith<$Res> {
  factory _$WordTapCopyWith(_WordTap value, $Res Function(_WordTap) _then) = __$WordTapCopyWithImpl;
@override @useResult
$Res call({
 int sentenceId, String surfaceForm
});




}
/// @nodoc
class __$WordTapCopyWithImpl<$Res>
    implements _$WordTapCopyWith<$Res> {
  __$WordTapCopyWithImpl(this._self, this._then);

  final _WordTap _self;
  final $Res Function(_WordTap) _then;

/// Create a copy of WordTap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentenceId = null,Object? surfaceForm = null,}) {
  return _then(_WordTap(
sentenceId: null == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int,surfaceForm: null == surfaceForm ? _self.surfaceForm : surfaceForm // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
