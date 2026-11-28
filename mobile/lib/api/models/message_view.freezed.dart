// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageView {

 int? get id; String? get role; String? get text; List<Correction>? get corrections; String? get followUp; String? get translation; DateTime? get createdAt;
/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageViewCopyWith<MessageView> get copyWith => _$MessageViewCopyWithImpl<MessageView>(this as MessageView, _$identity);

  /// Serializes this MessageView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageView&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.corrections, corrections)&&(identical(other.followUp, followUp) || other.followUp == followUp)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,text,const DeepCollectionEquality().hash(corrections),followUp,translation,createdAt);

@override
String toString() {
  return 'MessageView(id: $id, role: $role, text: $text, corrections: $corrections, followUp: $followUp, translation: $translation, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MessageViewCopyWith<$Res>  {
  factory $MessageViewCopyWith(MessageView value, $Res Function(MessageView) _then) = _$MessageViewCopyWithImpl;
@useResult
$Res call({
 int? id, String? role, String? text, List<Correction>? corrections, String? followUp, String? translation, DateTime? createdAt
});




}
/// @nodoc
class _$MessageViewCopyWithImpl<$Res>
    implements $MessageViewCopyWith<$Res> {
  _$MessageViewCopyWithImpl(this._self, this._then);

  final MessageView _self;
  final $Res Function(MessageView) _then;

/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? role = freezed,Object? text = freezed,Object? corrections = freezed,Object? followUp = freezed,Object? translation = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,corrections: freezed == corrections ? _self.corrections : corrections // ignore: cast_nullable_to_non_nullable
as List<Correction>?,followUp: freezed == followUp ? _self.followUp : followUp // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageView].
extension MessageViewPatterns on MessageView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageView value)  $default,){
final _that = this;
switch (_that) {
case _MessageView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageView value)?  $default,){
final _that = this;
switch (_that) {
case _MessageView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? role,  String? text,  List<Correction>? corrections,  String? followUp,  String? translation,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageView() when $default != null:
return $default(_that.id,_that.role,_that.text,_that.corrections,_that.followUp,_that.translation,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? role,  String? text,  List<Correction>? corrections,  String? followUp,  String? translation,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _MessageView():
return $default(_that.id,_that.role,_that.text,_that.corrections,_that.followUp,_that.translation,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? role,  String? text,  List<Correction>? corrections,  String? followUp,  String? translation,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageView() when $default != null:
return $default(_that.id,_that.role,_that.text,_that.corrections,_that.followUp,_that.translation,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageView implements MessageView {
  const _MessageView({this.id, this.role, this.text, final  List<Correction>? corrections, this.followUp, this.translation, this.createdAt}): _corrections = corrections;
  factory _MessageView.fromJson(Map<String, dynamic> json) => _$MessageViewFromJson(json);

@override final  int? id;
@override final  String? role;
@override final  String? text;
 final  List<Correction>? _corrections;
@override List<Correction>? get corrections {
  final value = _corrections;
  if (value == null) return null;
  if (_corrections is EqualUnmodifiableListView) return _corrections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? followUp;
@override final  String? translation;
@override final  DateTime? createdAt;

/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageViewCopyWith<_MessageView> get copyWith => __$MessageViewCopyWithImpl<_MessageView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageView&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other._corrections, _corrections)&&(identical(other.followUp, followUp) || other.followUp == followUp)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,text,const DeepCollectionEquality().hash(_corrections),followUp,translation,createdAt);

@override
String toString() {
  return 'MessageView(id: $id, role: $role, text: $text, corrections: $corrections, followUp: $followUp, translation: $translation, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MessageViewCopyWith<$Res> implements $MessageViewCopyWith<$Res> {
  factory _$MessageViewCopyWith(_MessageView value, $Res Function(_MessageView) _then) = __$MessageViewCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? role, String? text, List<Correction>? corrections, String? followUp, String? translation, DateTime? createdAt
});




}
/// @nodoc
class __$MessageViewCopyWithImpl<$Res>
    implements _$MessageViewCopyWith<$Res> {
  __$MessageViewCopyWithImpl(this._self, this._then);

  final _MessageView _self;
  final $Res Function(_MessageView) _then;

/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? role = freezed,Object? text = freezed,Object? corrections = freezed,Object? followUp = freezed,Object? translation = freezed,Object? createdAt = freezed,}) {
  return _then(_MessageView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,corrections: freezed == corrections ? _self._corrections : corrections // ignore: cast_nullable_to_non_nullable
as List<Correction>?,followUp: freezed == followUp ? _self.followUp : followUp // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
