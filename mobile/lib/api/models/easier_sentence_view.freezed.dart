// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'easier_sentence_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EasierSentenceView {

 int? get sentenceId; String? get text; List<WordSpan>? get newWords; String? get easierKey;
/// Create a copy of EasierSentenceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EasierSentenceViewCopyWith<EasierSentenceView> get copyWith => _$EasierSentenceViewCopyWithImpl<EasierSentenceView>(this as EasierSentenceView, _$identity);

  /// Serializes this EasierSentenceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EasierSentenceView&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.newWords, newWords)&&(identical(other.easierKey, easierKey) || other.easierKey == easierKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId,text,const DeepCollectionEquality().hash(newWords),easierKey);

@override
String toString() {
  return 'EasierSentenceView(sentenceId: $sentenceId, text: $text, newWords: $newWords, easierKey: $easierKey)';
}


}

/// @nodoc
abstract mixin class $EasierSentenceViewCopyWith<$Res>  {
  factory $EasierSentenceViewCopyWith(EasierSentenceView value, $Res Function(EasierSentenceView) _then) = _$EasierSentenceViewCopyWithImpl;
@useResult
$Res call({
 int? sentenceId, String? text, List<WordSpan>? newWords, String? easierKey
});




}
/// @nodoc
class _$EasierSentenceViewCopyWithImpl<$Res>
    implements $EasierSentenceViewCopyWith<$Res> {
  _$EasierSentenceViewCopyWithImpl(this._self, this._then);

  final EasierSentenceView _self;
  final $Res Function(EasierSentenceView) _then;

/// Create a copy of EasierSentenceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentenceId = freezed,Object? text = freezed,Object? newWords = freezed,Object? easierKey = freezed,}) {
  return _then(_self.copyWith(
sentenceId: freezed == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,newWords: freezed == newWords ? _self.newWords : newWords // ignore: cast_nullable_to_non_nullable
as List<WordSpan>?,easierKey: freezed == easierKey ? _self.easierKey : easierKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EasierSentenceView].
extension EasierSentenceViewPatterns on EasierSentenceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EasierSentenceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EasierSentenceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EasierSentenceView value)  $default,){
final _that = this;
switch (_that) {
case _EasierSentenceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EasierSentenceView value)?  $default,){
final _that = this;
switch (_that) {
case _EasierSentenceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? sentenceId,  String? text,  List<WordSpan>? newWords,  String? easierKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EasierSentenceView() when $default != null:
return $default(_that.sentenceId,_that.text,_that.newWords,_that.easierKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? sentenceId,  String? text,  List<WordSpan>? newWords,  String? easierKey)  $default,) {final _that = this;
switch (_that) {
case _EasierSentenceView():
return $default(_that.sentenceId,_that.text,_that.newWords,_that.easierKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? sentenceId,  String? text,  List<WordSpan>? newWords,  String? easierKey)?  $default,) {final _that = this;
switch (_that) {
case _EasierSentenceView() when $default != null:
return $default(_that.sentenceId,_that.text,_that.newWords,_that.easierKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EasierSentenceView implements EasierSentenceView {
  const _EasierSentenceView({this.sentenceId, this.text, final  List<WordSpan>? newWords, this.easierKey}): _newWords = newWords;
  factory _EasierSentenceView.fromJson(Map<String, dynamic> json) => _$EasierSentenceViewFromJson(json);

@override final  int? sentenceId;
@override final  String? text;
 final  List<WordSpan>? _newWords;
@override List<WordSpan>? get newWords {
  final value = _newWords;
  if (value == null) return null;
  if (_newWords is EqualUnmodifiableListView) return _newWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? easierKey;

/// Create a copy of EasierSentenceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EasierSentenceViewCopyWith<_EasierSentenceView> get copyWith => __$EasierSentenceViewCopyWithImpl<_EasierSentenceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EasierSentenceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EasierSentenceView&&(identical(other.sentenceId, sentenceId) || other.sentenceId == sentenceId)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other._newWords, _newWords)&&(identical(other.easierKey, easierKey) || other.easierKey == easierKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sentenceId,text,const DeepCollectionEquality().hash(_newWords),easierKey);

@override
String toString() {
  return 'EasierSentenceView(sentenceId: $sentenceId, text: $text, newWords: $newWords, easierKey: $easierKey)';
}


}

/// @nodoc
abstract mixin class _$EasierSentenceViewCopyWith<$Res> implements $EasierSentenceViewCopyWith<$Res> {
  factory _$EasierSentenceViewCopyWith(_EasierSentenceView value, $Res Function(_EasierSentenceView) _then) = __$EasierSentenceViewCopyWithImpl;
@override @useResult
$Res call({
 int? sentenceId, String? text, List<WordSpan>? newWords, String? easierKey
});




}
/// @nodoc
class __$EasierSentenceViewCopyWithImpl<$Res>
    implements _$EasierSentenceViewCopyWith<$Res> {
  __$EasierSentenceViewCopyWithImpl(this._self, this._then);

  final _EasierSentenceView _self;
  final $Res Function(_EasierSentenceView) _then;

/// Create a copy of EasierSentenceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentenceId = freezed,Object? text = freezed,Object? newWords = freezed,Object? easierKey = freezed,}) {
  return _then(_EasierSentenceView(
sentenceId: freezed == sentenceId ? _self.sentenceId : sentenceId // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,newWords: freezed == newWords ? _self._newWords : newWords // ignore: cast_nullable_to_non_nullable
as List<WordSpan>?,easierKey: freezed == easierKey ? _self.easierKey : easierKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
