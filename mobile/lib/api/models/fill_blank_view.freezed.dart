// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fill_blank_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FillBlankView {

 int? get index; String? get sentenceWithBlank; String? get hint;
/// Create a copy of FillBlankView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FillBlankViewCopyWith<FillBlankView> get copyWith => _$FillBlankViewCopyWithImpl<FillBlankView>(this as FillBlankView, _$identity);

  /// Serializes this FillBlankView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FillBlankView&&(identical(other.index, index) || other.index == index)&&(identical(other.sentenceWithBlank, sentenceWithBlank) || other.sentenceWithBlank == sentenceWithBlank)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,sentenceWithBlank,hint);

@override
String toString() {
  return 'FillBlankView(index: $index, sentenceWithBlank: $sentenceWithBlank, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $FillBlankViewCopyWith<$Res>  {
  factory $FillBlankViewCopyWith(FillBlankView value, $Res Function(FillBlankView) _then) = _$FillBlankViewCopyWithImpl;
@useResult
$Res call({
 int? index, String? sentenceWithBlank, String? hint
});




}
/// @nodoc
class _$FillBlankViewCopyWithImpl<$Res>
    implements $FillBlankViewCopyWith<$Res> {
  _$FillBlankViewCopyWithImpl(this._self, this._then);

  final FillBlankView _self;
  final $Res Function(FillBlankView) _then;

/// Create a copy of FillBlankView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = freezed,Object? sentenceWithBlank = freezed,Object? hint = freezed,}) {
  return _then(_self.copyWith(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,sentenceWithBlank: freezed == sentenceWithBlank ? _self.sentenceWithBlank : sentenceWithBlank // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FillBlankView].
extension FillBlankViewPatterns on FillBlankView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FillBlankView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FillBlankView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FillBlankView value)  $default,){
final _that = this;
switch (_that) {
case _FillBlankView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FillBlankView value)?  $default,){
final _that = this;
switch (_that) {
case _FillBlankView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? index,  String? sentenceWithBlank,  String? hint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FillBlankView() when $default != null:
return $default(_that.index,_that.sentenceWithBlank,_that.hint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? index,  String? sentenceWithBlank,  String? hint)  $default,) {final _that = this;
switch (_that) {
case _FillBlankView():
return $default(_that.index,_that.sentenceWithBlank,_that.hint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? index,  String? sentenceWithBlank,  String? hint)?  $default,) {final _that = this;
switch (_that) {
case _FillBlankView() when $default != null:
return $default(_that.index,_that.sentenceWithBlank,_that.hint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FillBlankView implements FillBlankView {
  const _FillBlankView({this.index, this.sentenceWithBlank, this.hint});
  factory _FillBlankView.fromJson(Map<String, dynamic> json) => _$FillBlankViewFromJson(json);

@override final  int? index;
@override final  String? sentenceWithBlank;
@override final  String? hint;

/// Create a copy of FillBlankView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FillBlankViewCopyWith<_FillBlankView> get copyWith => __$FillBlankViewCopyWithImpl<_FillBlankView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FillBlankViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FillBlankView&&(identical(other.index, index) || other.index == index)&&(identical(other.sentenceWithBlank, sentenceWithBlank) || other.sentenceWithBlank == sentenceWithBlank)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,sentenceWithBlank,hint);

@override
String toString() {
  return 'FillBlankView(index: $index, sentenceWithBlank: $sentenceWithBlank, hint: $hint)';
}


}

/// @nodoc
abstract mixin class _$FillBlankViewCopyWith<$Res> implements $FillBlankViewCopyWith<$Res> {
  factory _$FillBlankViewCopyWith(_FillBlankView value, $Res Function(_FillBlankView) _then) = __$FillBlankViewCopyWithImpl;
@override @useResult
$Res call({
 int? index, String? sentenceWithBlank, String? hint
});




}
/// @nodoc
class __$FillBlankViewCopyWithImpl<$Res>
    implements _$FillBlankViewCopyWith<$Res> {
  __$FillBlankViewCopyWithImpl(this._self, this._then);

  final _FillBlankView _self;
  final $Res Function(_FillBlankView) _then;

/// Create a copy of FillBlankView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? sentenceWithBlank = freezed,Object? hint = freezed,}) {
  return _then(_FillBlankView(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,sentenceWithBlank: freezed == sentenceWithBlank ? _self.sentenceWithBlank : sentenceWithBlank // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
