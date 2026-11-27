// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocab_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabItem {

 String get lemma; String get meaning; String get sentenceFromArticle;
/// Create a copy of VocabItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabItemCopyWith<VocabItem> get copyWith => _$VocabItemCopyWithImpl<VocabItem>(this as VocabItem, _$identity);

  /// Serializes this VocabItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabItem&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.sentenceFromArticle, sentenceFromArticle) || other.sentenceFromArticle == sentenceFromArticle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lemma,meaning,sentenceFromArticle);

@override
String toString() {
  return 'VocabItem(lemma: $lemma, meaning: $meaning, sentenceFromArticle: $sentenceFromArticle)';
}


}

/// @nodoc
abstract mixin class $VocabItemCopyWith<$Res>  {
  factory $VocabItemCopyWith(VocabItem value, $Res Function(VocabItem) _then) = _$VocabItemCopyWithImpl;
@useResult
$Res call({
 String lemma, String meaning, String sentenceFromArticle
});




}
/// @nodoc
class _$VocabItemCopyWithImpl<$Res>
    implements $VocabItemCopyWith<$Res> {
  _$VocabItemCopyWithImpl(this._self, this._then);

  final VocabItem _self;
  final $Res Function(VocabItem) _then;

/// Create a copy of VocabItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lemma = null,Object? meaning = null,Object? sentenceFromArticle = null,}) {
  return _then(_self.copyWith(
lemma: null == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,sentenceFromArticle: null == sentenceFromArticle ? _self.sentenceFromArticle : sentenceFromArticle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VocabItem].
extension VocabItemPatterns on VocabItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabItem value)  $default,){
final _that = this;
switch (_that) {
case _VocabItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabItem value)?  $default,){
final _that = this;
switch (_that) {
case _VocabItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lemma,  String meaning,  String sentenceFromArticle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabItem() when $default != null:
return $default(_that.lemma,_that.meaning,_that.sentenceFromArticle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lemma,  String meaning,  String sentenceFromArticle)  $default,) {final _that = this;
switch (_that) {
case _VocabItem():
return $default(_that.lemma,_that.meaning,_that.sentenceFromArticle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lemma,  String meaning,  String sentenceFromArticle)?  $default,) {final _that = this;
switch (_that) {
case _VocabItem() when $default != null:
return $default(_that.lemma,_that.meaning,_that.sentenceFromArticle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VocabItem implements VocabItem {
  const _VocabItem({required this.lemma, required this.meaning, required this.sentenceFromArticle});
  factory _VocabItem.fromJson(Map<String, dynamic> json) => _$VocabItemFromJson(json);

@override final  String lemma;
@override final  String meaning;
@override final  String sentenceFromArticle;

/// Create a copy of VocabItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabItemCopyWith<_VocabItem> get copyWith => __$VocabItemCopyWithImpl<_VocabItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VocabItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabItem&&(identical(other.lemma, lemma) || other.lemma == lemma)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.sentenceFromArticle, sentenceFromArticle) || other.sentenceFromArticle == sentenceFromArticle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lemma,meaning,sentenceFromArticle);

@override
String toString() {
  return 'VocabItem(lemma: $lemma, meaning: $meaning, sentenceFromArticle: $sentenceFromArticle)';
}


}

/// @nodoc
abstract mixin class _$VocabItemCopyWith<$Res> implements $VocabItemCopyWith<$Res> {
  factory _$VocabItemCopyWith(_VocabItem value, $Res Function(_VocabItem) _then) = __$VocabItemCopyWithImpl;
@override @useResult
$Res call({
 String lemma, String meaning, String sentenceFromArticle
});




}
/// @nodoc
class __$VocabItemCopyWithImpl<$Res>
    implements _$VocabItemCopyWith<$Res> {
  __$VocabItemCopyWithImpl(this._self, this._then);

  final _VocabItem _self;
  final $Res Function(_VocabItem) _then;

/// Create a copy of VocabItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lemma = null,Object? meaning = null,Object? sentenceFromArticle = null,}) {
  return _then(_VocabItem(
lemma: null == lemma ? _self.lemma : lemma // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,sentenceFromArticle: null == sentenceFromArticle ? _self.sentenceFromArticle : sentenceFromArticle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
