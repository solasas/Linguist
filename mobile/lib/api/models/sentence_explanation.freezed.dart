// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentence_explanation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SentenceExplanation {

 String get translation; String get explanation; List<KeyWord> get keyWords; GrammarNote? get grammarNote;
/// Create a copy of SentenceExplanation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentenceExplanationCopyWith<SentenceExplanation> get copyWith => _$SentenceExplanationCopyWithImpl<SentenceExplanation>(this as SentenceExplanation, _$identity);

  /// Serializes this SentenceExplanation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SentenceExplanation&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&const DeepCollectionEquality().equals(other.keyWords, keyWords)&&(identical(other.grammarNote, grammarNote) || other.grammarNote == grammarNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,translation,explanation,const DeepCollectionEquality().hash(keyWords),grammarNote);

@override
String toString() {
  return 'SentenceExplanation(translation: $translation, explanation: $explanation, keyWords: $keyWords, grammarNote: $grammarNote)';
}


}

/// @nodoc
abstract mixin class $SentenceExplanationCopyWith<$Res>  {
  factory $SentenceExplanationCopyWith(SentenceExplanation value, $Res Function(SentenceExplanation) _then) = _$SentenceExplanationCopyWithImpl;
@useResult
$Res call({
 String translation, String explanation, List<KeyWord> keyWords, GrammarNote? grammarNote
});


$GrammarNoteCopyWith<$Res>? get grammarNote;

}
/// @nodoc
class _$SentenceExplanationCopyWithImpl<$Res>
    implements $SentenceExplanationCopyWith<$Res> {
  _$SentenceExplanationCopyWithImpl(this._self, this._then);

  final SentenceExplanation _self;
  final $Res Function(SentenceExplanation) _then;

/// Create a copy of SentenceExplanation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? translation = null,Object? explanation = null,Object? keyWords = null,Object? grammarNote = freezed,}) {
  return _then(_self.copyWith(
translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,keyWords: null == keyWords ? _self.keyWords : keyWords // ignore: cast_nullable_to_non_nullable
as List<KeyWord>,grammarNote: freezed == grammarNote ? _self.grammarNote : grammarNote // ignore: cast_nullable_to_non_nullable
as GrammarNote?,
  ));
}
/// Create a copy of SentenceExplanation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrammarNoteCopyWith<$Res>? get grammarNote {
    if (_self.grammarNote == null) {
    return null;
  }

  return $GrammarNoteCopyWith<$Res>(_self.grammarNote!, (value) {
    return _then(_self.copyWith(grammarNote: value));
  });
}
}


/// Adds pattern-matching-related methods to [SentenceExplanation].
extension SentenceExplanationPatterns on SentenceExplanation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SentenceExplanation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SentenceExplanation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SentenceExplanation value)  $default,){
final _that = this;
switch (_that) {
case _SentenceExplanation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SentenceExplanation value)?  $default,){
final _that = this;
switch (_that) {
case _SentenceExplanation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String translation,  String explanation,  List<KeyWord> keyWords,  GrammarNote? grammarNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SentenceExplanation() when $default != null:
return $default(_that.translation,_that.explanation,_that.keyWords,_that.grammarNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String translation,  String explanation,  List<KeyWord> keyWords,  GrammarNote? grammarNote)  $default,) {final _that = this;
switch (_that) {
case _SentenceExplanation():
return $default(_that.translation,_that.explanation,_that.keyWords,_that.grammarNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String translation,  String explanation,  List<KeyWord> keyWords,  GrammarNote? grammarNote)?  $default,) {final _that = this;
switch (_that) {
case _SentenceExplanation() when $default != null:
return $default(_that.translation,_that.explanation,_that.keyWords,_that.grammarNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SentenceExplanation implements SentenceExplanation {
  const _SentenceExplanation({required this.translation, required this.explanation, required final  List<KeyWord> keyWords, this.grammarNote}): _keyWords = keyWords;
  factory _SentenceExplanation.fromJson(Map<String, dynamic> json) => _$SentenceExplanationFromJson(json);

@override final  String translation;
@override final  String explanation;
 final  List<KeyWord> _keyWords;
@override List<KeyWord> get keyWords {
  if (_keyWords is EqualUnmodifiableListView) return _keyWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyWords);
}

@override final  GrammarNote? grammarNote;

/// Create a copy of SentenceExplanation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentenceExplanationCopyWith<_SentenceExplanation> get copyWith => __$SentenceExplanationCopyWithImpl<_SentenceExplanation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SentenceExplanationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SentenceExplanation&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&const DeepCollectionEquality().equals(other._keyWords, _keyWords)&&(identical(other.grammarNote, grammarNote) || other.grammarNote == grammarNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,translation,explanation,const DeepCollectionEquality().hash(_keyWords),grammarNote);

@override
String toString() {
  return 'SentenceExplanation(translation: $translation, explanation: $explanation, keyWords: $keyWords, grammarNote: $grammarNote)';
}


}

/// @nodoc
abstract mixin class _$SentenceExplanationCopyWith<$Res> implements $SentenceExplanationCopyWith<$Res> {
  factory _$SentenceExplanationCopyWith(_SentenceExplanation value, $Res Function(_SentenceExplanation) _then) = __$SentenceExplanationCopyWithImpl;
@override @useResult
$Res call({
 String translation, String explanation, List<KeyWord> keyWords, GrammarNote? grammarNote
});


@override $GrammarNoteCopyWith<$Res>? get grammarNote;

}
/// @nodoc
class __$SentenceExplanationCopyWithImpl<$Res>
    implements _$SentenceExplanationCopyWith<$Res> {
  __$SentenceExplanationCopyWithImpl(this._self, this._then);

  final _SentenceExplanation _self;
  final $Res Function(_SentenceExplanation) _then;

/// Create a copy of SentenceExplanation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? translation = null,Object? explanation = null,Object? keyWords = null,Object? grammarNote = freezed,}) {
  return _then(_SentenceExplanation(
translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,keyWords: null == keyWords ? _self._keyWords : keyWords // ignore: cast_nullable_to_non_nullable
as List<KeyWord>,grammarNote: freezed == grammarNote ? _self.grammarNote : grammarNote // ignore: cast_nullable_to_non_nullable
as GrammarNote?,
  ));
}

/// Create a copy of SentenceExplanation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrammarNoteCopyWith<$Res>? get grammarNote {
    if (_self.grammarNote == null) {
    return null;
  }

  return $GrammarNoteCopyWith<$Res>(_self.grammarNote!, (value) {
    return _then(_self.copyWith(grammarNote: value));
  });
}
}

// dart format on
