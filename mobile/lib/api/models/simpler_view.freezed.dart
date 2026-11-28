// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simpler_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SimplerView {

 int? get messageId; String? get text; String? get translation;
/// Create a copy of SimplerView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimplerViewCopyWith<SimplerView> get copyWith => _$SimplerViewCopyWithImpl<SimplerView>(this as SimplerView, _$identity);

  /// Serializes this SimplerView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimplerView&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.text, text) || other.text == text)&&(identical(other.translation, translation) || other.translation == translation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,text,translation);

@override
String toString() {
  return 'SimplerView(messageId: $messageId, text: $text, translation: $translation)';
}


}

/// @nodoc
abstract mixin class $SimplerViewCopyWith<$Res>  {
  factory $SimplerViewCopyWith(SimplerView value, $Res Function(SimplerView) _then) = _$SimplerViewCopyWithImpl;
@useResult
$Res call({
 int? messageId, String? text, String? translation
});




}
/// @nodoc
class _$SimplerViewCopyWithImpl<$Res>
    implements $SimplerViewCopyWith<$Res> {
  _$SimplerViewCopyWithImpl(this._self, this._then);

  final SimplerView _self;
  final $Res Function(SimplerView) _then;

/// Create a copy of SimplerView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messageId = freezed,Object? text = freezed,Object? translation = freezed,}) {
  return _then(_self.copyWith(
messageId: freezed == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SimplerView].
extension SimplerViewPatterns on SimplerView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimplerView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimplerView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimplerView value)  $default,){
final _that = this;
switch (_that) {
case _SimplerView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimplerView value)?  $default,){
final _that = this;
switch (_that) {
case _SimplerView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? messageId,  String? text,  String? translation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimplerView() when $default != null:
return $default(_that.messageId,_that.text,_that.translation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? messageId,  String? text,  String? translation)  $default,) {final _that = this;
switch (_that) {
case _SimplerView():
return $default(_that.messageId,_that.text,_that.translation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? messageId,  String? text,  String? translation)?  $default,) {final _that = this;
switch (_that) {
case _SimplerView() when $default != null:
return $default(_that.messageId,_that.text,_that.translation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SimplerView implements SimplerView {
  const _SimplerView({this.messageId, this.text, this.translation});
  factory _SimplerView.fromJson(Map<String, dynamic> json) => _$SimplerViewFromJson(json);

@override final  int? messageId;
@override final  String? text;
@override final  String? translation;

/// Create a copy of SimplerView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimplerViewCopyWith<_SimplerView> get copyWith => __$SimplerViewCopyWithImpl<_SimplerView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimplerViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimplerView&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.text, text) || other.text == text)&&(identical(other.translation, translation) || other.translation == translation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,text,translation);

@override
String toString() {
  return 'SimplerView(messageId: $messageId, text: $text, translation: $translation)';
}


}

/// @nodoc
abstract mixin class _$SimplerViewCopyWith<$Res> implements $SimplerViewCopyWith<$Res> {
  factory _$SimplerViewCopyWith(_SimplerView value, $Res Function(_SimplerView) _then) = __$SimplerViewCopyWithImpl;
@override @useResult
$Res call({
 int? messageId, String? text, String? translation
});




}
/// @nodoc
class __$SimplerViewCopyWithImpl<$Res>
    implements _$SimplerViewCopyWith<$Res> {
  __$SimplerViewCopyWithImpl(this._self, this._then);

  final _SimplerView _self;
  final $Res Function(_SimplerView) _then;

/// Create a copy of SimplerView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messageId = freezed,Object? text = freezed,Object? translation = freezed,}) {
  return _then(_SimplerView(
messageId: freezed == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
