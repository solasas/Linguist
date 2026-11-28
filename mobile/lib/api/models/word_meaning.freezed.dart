// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_meaning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WordMeaning {

 String get lemma; String get partOfSpeech; String get meaningInContext; List<String> get otherMeanings; Example get example; String get cefrLevel; String? get gender; List<WordPart>? get parts; String? get sentenceTranslation; String? get tip;
/// Create a copy of WordMeaning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordMeaningCopyWith<WordMeaning> get copyWith => _$WordMeaningCopyWithImpl<WordMeaning>(this as WordMeaning, _$identity);

  /// Serializes this WordMeaning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordMeaning&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.partOfSpeech, partOfSpeech) || other.partOfSpeech == partOfSpeech)&&(identical(other.meaningInContext, meaningInContext) || other.meaningInContext == meaningInContext)&&const DeepCollectionEquality().equals(other.otherMeanings, otherMeanings)&&(identical(other.example, example) || other.example == example)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.gender, gender) || other.gender == gender)&&const DeepCollectionEquality().equals(other.parts, parts)&&(identical(other.sentenceTranslation, sentenceTranslation) || other.sentenceTranslation == sentenceTranslation)&&(identical(other.tip, tip) || other.tip == tip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lemma,partOfSpeech,meaningInContext,const DeepCollectionEquality().hash(otherMeanings),example,cefrLevel,gender,const DeepCollectionEquality().hash(parts),sentenceTranslation,tip);

@override
String toString() {
  return 'WordMeaning(lemma: $lemma, partOfSpeech: $partOfSpeech, meaningInContext: $meaningInContext, otherMeanings: $otherMeanings, example: $example, cefrLevel: $cefrLevel, gender: $gender, parts: $parts, sentenceTranslation: $sentenceTranslation, tip: $tip)';
}


}

/// @nodoc
abstract mixin class $WordMeaningCopyWith<$Res>  {
  factory $WordMeaningCopyWith(WordMeaning value, $Res Function(WordMeaning) _then) = _$WordMeaningCopyWithImpl;
@useResult
$Res call({
 String lemma, String partOfSpeech, String meaningInContext, List<String> otherMeanings, Example example, String cefrLevel, String? gender, List<WordPart>? parts, String? sentenceTranslation, String? tip
});


$ExampleCopyWith<$Res> get example;

}
/// @nodoc
class _$WordMeaningCopyWithImpl<$Res>
    implements $WordMeaningCopyWith<$Res> {
  _$WordMeaningCopyWithImpl(this._self, this._then);

  final WordMeaning _self;
  final $Res Function(WordMeaning) _then;

/// Create a copy of WordMeaning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lemma = null,Object? partOfSpeech = null,Object? meaningInContext = null,Object? otherMeanings = null,Object? example = null,Object? cefrLevel = null,Object? gender = freezed,Object? parts = freezed,Object? sentenceTranslation = freezed,Object? tip = freezed,}) {
  return _then(_self.copyWith(
lemma: null == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String,partOfSpeech: null == partOfSpeech ? _self.partOfSpeech : partOfSpeech // ignore: cast_nullable_to_non_nullable
as String,meaningInContext: null == meaningInContext ? _self.meaningInContext : meaningInContext // ignore: cast_nullable_to_non_nullable
as String,otherMeanings: null == otherMeanings ? _self.otherMeanings : otherMeanings // ignore: cast_nullable_to_non_nullable
as List<String>,example: null == example ? _self.example : example // ignore: cast_nullable_to_non_nullable
as Example,cefrLevel: null == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,parts: freezed == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as List<WordPart>?,sentenceTranslation: freezed == sentenceTranslation ? _self.sentenceTranslation : sentenceTranslation // ignore: cast_nullable_to_non_nullable
as String?,tip: freezed == tip ? _self.tip : tip // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WordMeaning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExampleCopyWith<$Res> get example {
  
  return $ExampleCopyWith<$Res>(_self.example, (value) {
    return _then(_self.copyWith(example: value));
  });
}
}


/// Adds pattern-matching-related methods to [WordMeaning].
extension WordMeaningPatterns on WordMeaning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordMeaning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordMeaning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordMeaning value)  $default,){
final _that = this;
switch (_that) {
case _WordMeaning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordMeaning value)?  $default,){
final _that = this;
switch (_that) {
case _WordMeaning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lemma,  String partOfSpeech,  String meaningInContext,  List<String> otherMeanings,  Example example,  String cefrLevel,  String? gender,  List<WordPart>? parts,  String? sentenceTranslation,  String? tip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordMeaning() when $default != null:
return $default(_that.lemma,_that.partOfSpeech,_that.meaningInContext,_that.otherMeanings,_that.example,_that.cefrLevel,_that.gender,_that.parts,_that.sentenceTranslation,_that.tip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lemma,  String partOfSpeech,  String meaningInContext,  List<String> otherMeanings,  Example example,  String cefrLevel,  String? gender,  List<WordPart>? parts,  String? sentenceTranslation,  String? tip)  $default,) {final _that = this;
switch (_that) {
case _WordMeaning():
return $default(_that.lemma,_that.partOfSpeech,_that.meaningInContext,_that.otherMeanings,_that.example,_that.cefrLevel,_that.gender,_that.parts,_that.sentenceTranslation,_that.tip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lemma,  String partOfSpeech,  String meaningInContext,  List<String> otherMeanings,  Example example,  String cefrLevel,  String? gender,  List<WordPart>? parts,  String? sentenceTranslation,  String? tip)?  $default,) {final _that = this;
switch (_that) {
case _WordMeaning() when $default != null:
return $default(_that.lemma,_that.partOfSpeech,_that.meaningInContext,_that.otherMeanings,_that.example,_that.cefrLevel,_that.gender,_that.parts,_that.sentenceTranslation,_that.tip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordMeaning implements WordMeaning {
  const _WordMeaning({required this.lemma, required this.partOfSpeech, required this.meaningInContext, required final  List<String> otherMeanings, required this.example, required this.cefrLevel, this.gender, final  List<WordPart>? parts, this.sentenceTranslation, this.tip}): _otherMeanings = otherMeanings,_parts = parts;
  factory _WordMeaning.fromJson(Map<String, dynamic> json) => _$WordMeaningFromJson(json);

@override final  String lemma;
@override final  String partOfSpeech;
@override final  String meaningInContext;
 final  List<String> _otherMeanings;
@override List<String> get otherMeanings {
  if (_otherMeanings is EqualUnmodifiableListView) return _otherMeanings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_otherMeanings);
}

@override final  Example example;
@override final  String cefrLevel;
@override final  String? gender;
 final  List<WordPart>? _parts;
@override List<WordPart>? get parts {
  final value = _parts;
  if (value == null) return null;
  if (_parts is EqualUnmodifiableListView) return _parts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? sentenceTranslation;
@override final  String? tip;

/// Create a copy of WordMeaning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordMeaningCopyWith<_WordMeaning> get copyWith => __$WordMeaningCopyWithImpl<_WordMeaning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordMeaningToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordMeaning&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.partOfSpeech, partOfSpeech) || other.partOfSpeech == partOfSpeech)&&(identical(other.meaningInContext, meaningInContext) || other.meaningInContext == meaningInContext)&&const DeepCollectionEquality().equals(other._otherMeanings, _otherMeanings)&&(identical(other.example, example) || other.example == example)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.gender, gender) || other.gender == gender)&&const DeepCollectionEquality().equals(other._parts, _parts)&&(identical(other.sentenceTranslation, sentenceTranslation) || other.sentenceTranslation == sentenceTranslation)&&(identical(other.tip, tip) || other.tip == tip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lemma,partOfSpeech,meaningInContext,const DeepCollectionEquality().hash(_otherMeanings),example,cefrLevel,gender,const DeepCollectionEquality().hash(_parts),sentenceTranslation,tip);

@override
String toString() {
  return 'WordMeaning(lemma: $lemma, partOfSpeech: $partOfSpeech, meaningInContext: $meaningInContext, otherMeanings: $otherMeanings, example: $example, cefrLevel: $cefrLevel, gender: $gender, parts: $parts, sentenceTranslation: $sentenceTranslation, tip: $tip)';
}


}

/// @nodoc
abstract mixin class _$WordMeaningCopyWith<$Res> implements $WordMeaningCopyWith<$Res> {
  factory _$WordMeaningCopyWith(_WordMeaning value, $Res Function(_WordMeaning) _then) = __$WordMeaningCopyWithImpl;
@override @useResult
$Res call({
 String lemma, String partOfSpeech, String meaningInContext, List<String> otherMeanings, Example example, String cefrLevel, String? gender, List<WordPart>? parts, String? sentenceTranslation, String? tip
});


@override $ExampleCopyWith<$Res> get example;

}
/// @nodoc
class __$WordMeaningCopyWithImpl<$Res>
    implements _$WordMeaningCopyWith<$Res> {
  __$WordMeaningCopyWithImpl(this._self, this._then);

  final _WordMeaning _self;
  final $Res Function(_WordMeaning) _then;

/// Create a copy of WordMeaning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lemma = null,Object? partOfSpeech = null,Object? meaningInContext = null,Object? otherMeanings = null,Object? example = null,Object? cefrLevel = null,Object? gender = freezed,Object? parts = freezed,Object? sentenceTranslation = freezed,Object? tip = freezed,}) {
  return _then(_WordMeaning(
lemma: null == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String,partOfSpeech: null == partOfSpeech ? _self.partOfSpeech : partOfSpeech // ignore: cast_nullable_to_non_nullable
as String,meaningInContext: null == meaningInContext ? _self.meaningInContext : meaningInContext // ignore: cast_nullable_to_non_nullable
as String,otherMeanings: null == otherMeanings ? _self._otherMeanings : otherMeanings // ignore: cast_nullable_to_non_nullable
as List<String>,example: null == example ? _self.example : example // ignore: cast_nullable_to_non_nullable
as Example,cefrLevel: null == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,parts: freezed == parts ? _self._parts : parts // ignore: cast_nullable_to_non_nullable
as List<WordPart>?,sentenceTranslation: freezed == sentenceTranslation ? _self.sentenceTranslation : sentenceTranslation // ignore: cast_nullable_to_non_nullable
as String?,tip: freezed == tip ? _self.tip : tip // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WordMeaning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExampleCopyWith<$Res> get example {
  
  return $ExampleCopyWith<$Res>(_self.example, (value) {
    return _then(_self.copyWith(example: value));
  });
}
}

// dart format on
