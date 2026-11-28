// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_part.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WordPart {

 String get text; String get meaning;
/// Create a copy of WordPart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordPartCopyWith<WordPart> get copyWith => _$WordPartCopyWithImpl<WordPart>(this as WordPart, _$identity);

  /// Serializes this WordPart to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordPart&&(identical(other.text, text) || other.text == text)&&(identical(other.meaning, meaning) || other.meaning == meaning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,meaning);

@override
String toString() {
  return 'WordPart(text: $text, meaning: $meaning)';
}


}

/// @nodoc
abstract mixin class $WordPartCopyWith<$Res>  {
  factory $WordPartCopyWith(WordPart value, $Res Function(WordPart) _then) = _$WordPartCopyWithImpl;
@useResult
$Res call({
 String text, String meaning
});




}
/// @nodoc
class _$WordPartCopyWithImpl<$Res>
    implements $WordPartCopyWith<$Res> {
  _$WordPartCopyWithImpl(this._self, this._then);

  final WordPart _self;
  final $Res Function(WordPart) _then;

/// Create a copy of WordPart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? meaning = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WordPart].
extension WordPartPatterns on WordPart {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordPart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordPart() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordPart value)  $default,){
final _that = this;
switch (_that) {
case _WordPart():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordPart value)?  $default,){
final _that = this;
switch (_that) {
case _WordPart() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  String meaning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordPart() when $default != null:
return $default(_that.text,_that.meaning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  String meaning)  $default,) {final _that = this;
switch (_that) {
case _WordPart():
return $default(_that.text,_that.meaning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  String meaning)?  $default,) {final _that = this;
switch (_that) {
case _WordPart() when $default != null:
return $default(_that.text,_that.meaning);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordPart implements WordPart {
  const _WordPart({required this.text, required this.meaning});
  factory _WordPart.fromJson(Map<String, dynamic> json) => _$WordPartFromJson(json);

@override final  String text;
@override final  String meaning;

/// Create a copy of WordPart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordPartCopyWith<_WordPart> get copyWith => __$WordPartCopyWithImpl<_WordPart>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordPartToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordPart&&(identical(other.text, text) || other.text == text)&&(identical(other.meaning, meaning) || other.meaning == meaning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,meaning);

@override
String toString() {
  return 'WordPart(text: $text, meaning: $meaning)';
}


}

/// @nodoc
abstract mixin class _$WordPartCopyWith<$Res> implements $WordPartCopyWith<$Res> {
  factory _$WordPartCopyWith(_WordPart value, $Res Function(_WordPart) _then) = __$WordPartCopyWithImpl;
@override @useResult
$Res call({
 String text, String meaning
});




}
/// @nodoc
class __$WordPartCopyWithImpl<$Res>
    implements _$WordPartCopyWith<$Res> {
  __$WordPartCopyWithImpl(this._self, this._then);

  final _WordPart _self;
  final $Res Function(_WordPart) _then;

/// Create a copy of WordPart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? meaning = null,}) {
  return _then(_WordPart(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
