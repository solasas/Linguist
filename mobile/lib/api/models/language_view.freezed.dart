// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'language_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LanguageView {

 int? get id; String? get targetLanguage; LanguageViewCefrLevel? get cefrLevel; DateTime? get addedAt;
/// Create a copy of LanguageView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageViewCopyWith<LanguageView> get copyWith => _$LanguageViewCopyWithImpl<LanguageView>(this as LanguageView, _$identity);

  /// Serializes this LanguageView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageView&&(identical(other.id, id) || other.id == id)&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,targetLanguage,cefrLevel,addedAt);

@override
String toString() {
  return 'LanguageView(id: $id, targetLanguage: $targetLanguage, cefrLevel: $cefrLevel, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class $LanguageViewCopyWith<$Res>  {
  factory $LanguageViewCopyWith(LanguageView value, $Res Function(LanguageView) _then) = _$LanguageViewCopyWithImpl;
@useResult
$Res call({
 int? id, String? targetLanguage, LanguageViewCefrLevel? cefrLevel, DateTime? addedAt
});




}
/// @nodoc
class _$LanguageViewCopyWithImpl<$Res>
    implements $LanguageViewCopyWith<$Res> {
  _$LanguageViewCopyWithImpl(this._self, this._then);

  final LanguageView _self;
  final $Res Function(LanguageView) _then;

/// Create a copy of LanguageView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? targetLanguage = freezed,Object? cefrLevel = freezed,Object? addedAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,targetLanguage: freezed == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as LanguageViewCefrLevel?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageView].
extension LanguageViewPatterns on LanguageView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageView value)  $default,){
final _that = this;
switch (_that) {
case _LanguageView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageView value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? targetLanguage,  LanguageViewCefrLevel? cefrLevel,  DateTime? addedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageView() when $default != null:
return $default(_that.id,_that.targetLanguage,_that.cefrLevel,_that.addedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? targetLanguage,  LanguageViewCefrLevel? cefrLevel,  DateTime? addedAt)  $default,) {final _that = this;
switch (_that) {
case _LanguageView():
return $default(_that.id,_that.targetLanguage,_that.cefrLevel,_that.addedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? targetLanguage,  LanguageViewCefrLevel? cefrLevel,  DateTime? addedAt)?  $default,) {final _that = this;
switch (_that) {
case _LanguageView() when $default != null:
return $default(_that.id,_that.targetLanguage,_that.cefrLevel,_that.addedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LanguageView implements LanguageView {
  const _LanguageView({this.id, this.targetLanguage, this.cefrLevel, this.addedAt});
  factory _LanguageView.fromJson(Map<String, dynamic> json) => _$LanguageViewFromJson(json);

@override final  int? id;
@override final  String? targetLanguage;
@override final  LanguageViewCefrLevel? cefrLevel;
@override final  DateTime? addedAt;

/// Create a copy of LanguageView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageViewCopyWith<_LanguageView> get copyWith => __$LanguageViewCopyWithImpl<_LanguageView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageView&&(identical(other.id, id) || other.id == id)&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,targetLanguage,cefrLevel,addedAt);

@override
String toString() {
  return 'LanguageView(id: $id, targetLanguage: $targetLanguage, cefrLevel: $cefrLevel, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class _$LanguageViewCopyWith<$Res> implements $LanguageViewCopyWith<$Res> {
  factory _$LanguageViewCopyWith(_LanguageView value, $Res Function(_LanguageView) _then) = __$LanguageViewCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? targetLanguage, LanguageViewCefrLevel? cefrLevel, DateTime? addedAt
});




}
/// @nodoc
class __$LanguageViewCopyWithImpl<$Res>
    implements _$LanguageViewCopyWith<$Res> {
  __$LanguageViewCopyWithImpl(this._self, this._then);

  final _LanguageView _self;
  final $Res Function(_LanguageView) _then;

/// Create a copy of LanguageView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? targetLanguage = freezed,Object? cefrLevel = freezed,Object? addedAt = freezed,}) {
  return _then(_LanguageView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,targetLanguage: freezed == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as LanguageViewCefrLevel?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
