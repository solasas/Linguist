// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'easier_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EasierView {

 List<EasierSentenceView>? get sentences;
/// Create a copy of EasierView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EasierViewCopyWith<EasierView> get copyWith => _$EasierViewCopyWithImpl<EasierView>(this as EasierView, _$identity);

  /// Serializes this EasierView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EasierView&&const DeepCollectionEquality().equals(other.sentences, sentences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sentences));

@override
String toString() {
  return 'EasierView(sentences: $sentences)';
}


}

/// @nodoc
abstract mixin class $EasierViewCopyWith<$Res>  {
  factory $EasierViewCopyWith(EasierView value, $Res Function(EasierView) _then) = _$EasierViewCopyWithImpl;
@useResult
$Res call({
 List<EasierSentenceView>? sentences
});




}
/// @nodoc
class _$EasierViewCopyWithImpl<$Res>
    implements $EasierViewCopyWith<$Res> {
  _$EasierViewCopyWithImpl(this._self, this._then);

  final EasierView _self;
  final $Res Function(EasierView) _then;

/// Create a copy of EasierView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentences = freezed,}) {
  return _then(_self.copyWith(
sentences: freezed == sentences ? _self.sentences : sentences // ignore: cast_nullable_to_non_nullable
as List<EasierSentenceView>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EasierView].
extension EasierViewPatterns on EasierView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EasierView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EasierView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EasierView value)  $default,){
final _that = this;
switch (_that) {
case _EasierView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EasierView value)?  $default,){
final _that = this;
switch (_that) {
case _EasierView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<EasierSentenceView>? sentences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EasierView() when $default != null:
return $default(_that.sentences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<EasierSentenceView>? sentences)  $default,) {final _that = this;
switch (_that) {
case _EasierView():
return $default(_that.sentences);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<EasierSentenceView>? sentences)?  $default,) {final _that = this;
switch (_that) {
case _EasierView() when $default != null:
return $default(_that.sentences);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EasierView implements EasierView {
  const _EasierView({final  List<EasierSentenceView>? sentences}): _sentences = sentences;
  factory _EasierView.fromJson(Map<String, dynamic> json) => _$EasierViewFromJson(json);

 final  List<EasierSentenceView>? _sentences;
@override List<EasierSentenceView>? get sentences {
  final value = _sentences;
  if (value == null) return null;
  if (_sentences is EqualUnmodifiableListView) return _sentences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of EasierView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EasierViewCopyWith<_EasierView> get copyWith => __$EasierViewCopyWithImpl<_EasierView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EasierViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EasierView&&const DeepCollectionEquality().equals(other._sentences, _sentences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sentences));

@override
String toString() {
  return 'EasierView(sentences: $sentences)';
}


}

/// @nodoc
abstract mixin class _$EasierViewCopyWith<$Res> implements $EasierViewCopyWith<$Res> {
  factory _$EasierViewCopyWith(_EasierView value, $Res Function(_EasierView) _then) = __$EasierViewCopyWithImpl;
@override @useResult
$Res call({
 List<EasierSentenceView>? sentences
});




}
/// @nodoc
class __$EasierViewCopyWithImpl<$Res>
    implements _$EasierViewCopyWith<$Res> {
  __$EasierViewCopyWithImpl(this._self, this._then);

  final _EasierView _self;
  final $Res Function(_EasierView) _then;

/// Create a copy of EasierView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentences = freezed,}) {
  return _then(_EasierView(
sentences: freezed == sentences ? _self._sentences : sentences // ignore: cast_nullable_to_non_nullable
as List<EasierSentenceView>?,
  ));
}


}

// dart format on
