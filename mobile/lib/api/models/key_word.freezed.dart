// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'key_word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KeyWord {

 String get word; String get lemma; String get meaning; String? get note;
/// Create a copy of KeyWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyWordCopyWith<KeyWord> get copyWith => _$KeyWordCopyWithImpl<KeyWord>(this as KeyWord, _$identity);

  /// Serializes this KeyWord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyWord&&(identical(other.word, word) || other.word == word)&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,word,lemma,meaning,note);

@override
String toString() {
  return 'KeyWord(word: $word, lemma: $lemma, meaning: $meaning, note: $note)';
}


}

/// @nodoc
abstract mixin class $KeyWordCopyWith<$Res>  {
  factory $KeyWordCopyWith(KeyWord value, $Res Function(KeyWord) _then) = _$KeyWordCopyWithImpl;
@useResult
$Res call({
 String word, String lemma, String meaning, String? note
});




}
/// @nodoc
class _$KeyWordCopyWithImpl<$Res>
    implements $KeyWordCopyWith<$Res> {
  _$KeyWordCopyWithImpl(this._self, this._then);

  final KeyWord _self;
  final $Res Function(KeyWord) _then;

/// Create a copy of KeyWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? word = null,Object? lemma = null,Object? meaning = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,lemma: null == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KeyWord].
extension KeyWordPatterns on KeyWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyWord value)  $default,){
final _that = this;
switch (_that) {
case _KeyWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyWord value)?  $default,){
final _that = this;
switch (_that) {
case _KeyWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String word,  String lemma,  String meaning,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyWord() when $default != null:
return $default(_that.word,_that.lemma,_that.meaning,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String word,  String lemma,  String meaning,  String? note)  $default,) {final _that = this;
switch (_that) {
case _KeyWord():
return $default(_that.word,_that.lemma,_that.meaning,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String word,  String lemma,  String meaning,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _KeyWord() when $default != null:
return $default(_that.word,_that.lemma,_that.meaning,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KeyWord implements KeyWord {
  const _KeyWord({required this.word, required this.lemma, required this.meaning, this.note});
  factory _KeyWord.fromJson(Map<String, dynamic> json) => _$KeyWordFromJson(json);

@override final  String word;
@override final  String lemma;
@override final  String meaning;
@override final  String? note;

/// Create a copy of KeyWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyWordCopyWith<_KeyWord> get copyWith => __$KeyWordCopyWithImpl<_KeyWord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KeyWordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyWord&&(identical(other.word, word) || other.word == word)&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,word,lemma,meaning,note);

@override
String toString() {
  return 'KeyWord(word: $word, lemma: $lemma, meaning: $meaning, note: $note)';
}


}

/// @nodoc
abstract mixin class _$KeyWordCopyWith<$Res> implements $KeyWordCopyWith<$Res> {
  factory _$KeyWordCopyWith(_KeyWord value, $Res Function(_KeyWord) _then) = __$KeyWordCopyWithImpl;
@override @useResult
$Res call({
 String word, String lemma, String meaning, String? note
});




}
/// @nodoc
class __$KeyWordCopyWithImpl<$Res>
    implements _$KeyWordCopyWith<$Res> {
  __$KeyWordCopyWithImpl(this._self, this._then);

  final _KeyWord _self;
  final $Res Function(_KeyWord) _then;

/// Create a copy of KeyWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? word = null,Object? lemma = null,Object? meaning = null,Object? note = freezed,}) {
  return _then(_KeyWord(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,lemma: null == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
