// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentence_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SentenceView {

 int? get id; int? get position; String? get text; List<WordSpan>? get newWords; bool? get tooHard;
/// Create a copy of SentenceView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentenceViewCopyWith<SentenceView> get copyWith => _$SentenceViewCopyWithImpl<SentenceView>(this as SentenceView, _$identity);

  /// Serializes this SentenceView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SentenceView&&(identical(other.id, id) || other.id == id)&&(identical(other.position, position) || other.position == position)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.newWords, newWords)&&(identical(other.tooHard, tooHard) || other.tooHard == tooHard));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,position,text,const DeepCollectionEquality().hash(newWords),tooHard);

@override
String toString() {
  return 'SentenceView(id: $id, position: $position, text: $text, newWords: $newWords, tooHard: $tooHard)';
}


}

/// @nodoc
abstract mixin class $SentenceViewCopyWith<$Res>  {
  factory $SentenceViewCopyWith(SentenceView value, $Res Function(SentenceView) _then) = _$SentenceViewCopyWithImpl;
@useResult
$Res call({
 int? id, int? position, String? text, List<WordSpan>? newWords, bool? tooHard
});




}
/// @nodoc
class _$SentenceViewCopyWithImpl<$Res>
    implements $SentenceViewCopyWith<$Res> {
  _$SentenceViewCopyWithImpl(this._self, this._then);

  final SentenceView _self;
  final $Res Function(SentenceView) _then;

/// Create a copy of SentenceView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? position = freezed,Object? text = freezed,Object? newWords = freezed,Object? tooHard = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,newWords: freezed == newWords ? _self.newWords : newWords // ignore: cast_nullable_to_non_nullable
as List<WordSpan>?,tooHard: freezed == tooHard ? _self.tooHard : tooHard // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SentenceView].
extension SentenceViewPatterns on SentenceView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SentenceView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SentenceView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SentenceView value)  $default,){
final _that = this;
switch (_that) {
case _SentenceView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SentenceView value)?  $default,){
final _that = this;
switch (_that) {
case _SentenceView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int? position,  String? text,  List<WordSpan>? newWords,  bool? tooHard)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SentenceView() when $default != null:
return $default(_that.id,_that.position,_that.text,_that.newWords,_that.tooHard);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int? position,  String? text,  List<WordSpan>? newWords,  bool? tooHard)  $default,) {final _that = this;
switch (_that) {
case _SentenceView():
return $default(_that.id,_that.position,_that.text,_that.newWords,_that.tooHard);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int? position,  String? text,  List<WordSpan>? newWords,  bool? tooHard)?  $default,) {final _that = this;
switch (_that) {
case _SentenceView() when $default != null:
return $default(_that.id,_that.position,_that.text,_that.newWords,_that.tooHard);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SentenceView implements SentenceView {
  const _SentenceView({this.id, this.position, this.text, final  List<WordSpan>? newWords, this.tooHard}): _newWords = newWords;
  factory _SentenceView.fromJson(Map<String, dynamic> json) => _$SentenceViewFromJson(json);

@override final  int? id;
@override final  int? position;
@override final  String? text;
 final  List<WordSpan>? _newWords;
@override List<WordSpan>? get newWords {
  final value = _newWords;
  if (value == null) return null;
  if (_newWords is EqualUnmodifiableListView) return _newWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? tooHard;

/// Create a copy of SentenceView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentenceViewCopyWith<_SentenceView> get copyWith => __$SentenceViewCopyWithImpl<_SentenceView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SentenceViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SentenceView&&(identical(other.id, id) || other.id == id)&&(identical(other.position, position) || other.position == position)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other._newWords, _newWords)&&(identical(other.tooHard, tooHard) || other.tooHard == tooHard));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,position,text,const DeepCollectionEquality().hash(_newWords),tooHard);

@override
String toString() {
  return 'SentenceView(id: $id, position: $position, text: $text, newWords: $newWords, tooHard: $tooHard)';
}


}

/// @nodoc
abstract mixin class _$SentenceViewCopyWith<$Res> implements $SentenceViewCopyWith<$Res> {
  factory _$SentenceViewCopyWith(_SentenceView value, $Res Function(_SentenceView) _then) = __$SentenceViewCopyWithImpl;
@override @useResult
$Res call({
 int? id, int? position, String? text, List<WordSpan>? newWords, bool? tooHard
});




}
/// @nodoc
class __$SentenceViewCopyWithImpl<$Res>
    implements _$SentenceViewCopyWith<$Res> {
  __$SentenceViewCopyWithImpl(this._self, this._then);

  final _SentenceView _self;
  final $Res Function(_SentenceView) _then;

/// Create a copy of SentenceView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? position = freezed,Object? text = freezed,Object? newWords = freezed,Object? tooHard = freezed,}) {
  return _then(_SentenceView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,newWords: freezed == newWords ? _self._newWords : newWords // ignore: cast_nullable_to_non_nullable
as List<WordSpan>?,tooHard: freezed == tooHard ? _self.tooHard : tooHard // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
