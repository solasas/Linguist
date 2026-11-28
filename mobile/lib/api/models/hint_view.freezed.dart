// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hint_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HintView {

 String? get answer; String? get translation;
/// Create a copy of HintView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HintViewCopyWith<HintView> get copyWith => _$HintViewCopyWithImpl<HintView>(this as HintView, _$identity);

  /// Serializes this HintView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HintView&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.translation, translation) || other.translation == translation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,answer,translation);

@override
String toString() {
  return 'HintView(answer: $answer, translation: $translation)';
}


}

/// @nodoc
abstract mixin class $HintViewCopyWith<$Res>  {
  factory $HintViewCopyWith(HintView value, $Res Function(HintView) _then) = _$HintViewCopyWithImpl;
@useResult
$Res call({
 String? answer, String? translation
});




}
/// @nodoc
class _$HintViewCopyWithImpl<$Res>
    implements $HintViewCopyWith<$Res> {
  _$HintViewCopyWithImpl(this._self, this._then);

  final HintView _self;
  final $Res Function(HintView) _then;

/// Create a copy of HintView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answer = freezed,Object? translation = freezed,}) {
  return _then(_self.copyWith(
answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HintView].
extension HintViewPatterns on HintView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HintView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HintView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HintView value)  $default,){
final _that = this;
switch (_that) {
case _HintView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HintView value)?  $default,){
final _that = this;
switch (_that) {
case _HintView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? answer,  String? translation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HintView() when $default != null:
return $default(_that.answer,_that.translation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? answer,  String? translation)  $default,) {final _that = this;
switch (_that) {
case _HintView():
return $default(_that.answer,_that.translation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? answer,  String? translation)?  $default,) {final _that = this;
switch (_that) {
case _HintView() when $default != null:
return $default(_that.answer,_that.translation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HintView implements HintView {
  const _HintView({this.answer, this.translation});
  factory _HintView.fromJson(Map<String, dynamic> json) => _$HintViewFromJson(json);

@override final  String? answer;
@override final  String? translation;

/// Create a copy of HintView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HintViewCopyWith<_HintView> get copyWith => __$HintViewCopyWithImpl<_HintView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HintViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HintView&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.translation, translation) || other.translation == translation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,answer,translation);

@override
String toString() {
  return 'HintView(answer: $answer, translation: $translation)';
}


}

/// @nodoc
abstract mixin class _$HintViewCopyWith<$Res> implements $HintViewCopyWith<$Res> {
  factory _$HintViewCopyWith(_HintView value, $Res Function(_HintView) _then) = __$HintViewCopyWithImpl;
@override @useResult
$Res call({
 String? answer, String? translation
});




}
/// @nodoc
class __$HintViewCopyWithImpl<$Res>
    implements _$HintViewCopyWith<$Res> {
  __$HintViewCopyWithImpl(this._self, this._then);

  final _HintView _self;
  final $Res Function(_HintView) _then;

/// Create a copy of HintView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answer = freezed,Object? translation = freezed,}) {
  return _then(_HintView(
answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
