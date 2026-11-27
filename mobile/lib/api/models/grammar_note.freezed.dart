// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grammar_note.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GrammarNote {

 String get pattern; String get explanation; String get exampleFromSentence;
/// Create a copy of GrammarNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GrammarNoteCopyWith<GrammarNote> get copyWith => _$GrammarNoteCopyWithImpl<GrammarNote>(this as GrammarNote, _$identity);

  /// Serializes this GrammarNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GrammarNote&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.exampleFromSentence, exampleFromSentence) || other.exampleFromSentence == exampleFromSentence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pattern,explanation,exampleFromSentence);

@override
String toString() {
  return 'GrammarNote(pattern: $pattern, explanation: $explanation, exampleFromSentence: $exampleFromSentence)';
}


}

/// @nodoc
abstract mixin class $GrammarNoteCopyWith<$Res>  {
  factory $GrammarNoteCopyWith(GrammarNote value, $Res Function(GrammarNote) _then) = _$GrammarNoteCopyWithImpl;
@useResult
$Res call({
 String pattern, String explanation, String exampleFromSentence
});




}
/// @nodoc
class _$GrammarNoteCopyWithImpl<$Res>
    implements $GrammarNoteCopyWith<$Res> {
  _$GrammarNoteCopyWithImpl(this._self, this._then);

  final GrammarNote _self;
  final $Res Function(GrammarNote) _then;

/// Create a copy of GrammarNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pattern = null,Object? explanation = null,Object? exampleFromSentence = null,}) {
  return _then(_self.copyWith(
pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,exampleFromSentence: null == exampleFromSentence ? _self.exampleFromSentence : exampleFromSentence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GrammarNote].
extension GrammarNotePatterns on GrammarNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GrammarNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GrammarNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GrammarNote value)  $default,){
final _that = this;
switch (_that) {
case _GrammarNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GrammarNote value)?  $default,){
final _that = this;
switch (_that) {
case _GrammarNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String pattern,  String explanation,  String exampleFromSentence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GrammarNote() when $default != null:
return $default(_that.pattern,_that.explanation,_that.exampleFromSentence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String pattern,  String explanation,  String exampleFromSentence)  $default,) {final _that = this;
switch (_that) {
case _GrammarNote():
return $default(_that.pattern,_that.explanation,_that.exampleFromSentence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String pattern,  String explanation,  String exampleFromSentence)?  $default,) {final _that = this;
switch (_that) {
case _GrammarNote() when $default != null:
return $default(_that.pattern,_that.explanation,_that.exampleFromSentence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GrammarNote implements GrammarNote {
  const _GrammarNote({required this.pattern, required this.explanation, required this.exampleFromSentence});
  factory _GrammarNote.fromJson(Map<String, dynamic> json) => _$GrammarNoteFromJson(json);

@override final  String pattern;
@override final  String explanation;
@override final  String exampleFromSentence;

/// Create a copy of GrammarNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrammarNoteCopyWith<_GrammarNote> get copyWith => __$GrammarNoteCopyWithImpl<_GrammarNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GrammarNoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GrammarNote&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.exampleFromSentence, exampleFromSentence) || other.exampleFromSentence == exampleFromSentence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pattern,explanation,exampleFromSentence);

@override
String toString() {
  return 'GrammarNote(pattern: $pattern, explanation: $explanation, exampleFromSentence: $exampleFromSentence)';
}


}

/// @nodoc
abstract mixin class _$GrammarNoteCopyWith<$Res> implements $GrammarNoteCopyWith<$Res> {
  factory _$GrammarNoteCopyWith(_GrammarNote value, $Res Function(_GrammarNote) _then) = __$GrammarNoteCopyWithImpl;
@override @useResult
$Res call({
 String pattern, String explanation, String exampleFromSentence
});




}
/// @nodoc
class __$GrammarNoteCopyWithImpl<$Res>
    implements _$GrammarNoteCopyWith<$Res> {
  __$GrammarNoteCopyWithImpl(this._self, this._then);

  final _GrammarNote _self;
  final $Res Function(_GrammarNote) _then;

/// Create a copy of GrammarNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pattern = null,Object? explanation = null,Object? exampleFromSentence = null,}) {
  return _then(_GrammarNote(
pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,exampleFromSentence: null == exampleFromSentence ? _self.exampleFromSentence : exampleFromSentence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
