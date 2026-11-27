// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteCount {

 String? get note; int? get count;
/// Create a copy of NoteCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteCountCopyWith<NoteCount> get copyWith => _$NoteCountCopyWithImpl<NoteCount>(this as NoteCount, _$identity);

  /// Serializes this NoteCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCount&&(identical(other.note, note) || other.note == note)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,note,count);

@override
String toString() {
  return 'NoteCount(note: $note, count: $count)';
}


}

/// @nodoc
abstract mixin class $NoteCountCopyWith<$Res>  {
  factory $NoteCountCopyWith(NoteCount value, $Res Function(NoteCount) _then) = _$NoteCountCopyWithImpl;
@useResult
$Res call({
 String? note, int? count
});




}
/// @nodoc
class _$NoteCountCopyWithImpl<$Res>
    implements $NoteCountCopyWith<$Res> {
  _$NoteCountCopyWithImpl(this._self, this._then);

  final NoteCount _self;
  final $Res Function(NoteCount) _then;

/// Create a copy of NoteCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = freezed,Object? count = freezed,}) {
  return _then(_self.copyWith(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteCount].
extension NoteCountPatterns on NoteCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteCount value)  $default,){
final _that = this;
switch (_that) {
case _NoteCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteCount value)?  $default,){
final _that = this;
switch (_that) {
case _NoteCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? note,  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteCount() when $default != null:
return $default(_that.note,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? note,  int? count)  $default,) {final _that = this;
switch (_that) {
case _NoteCount():
return $default(_that.note,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? note,  int? count)?  $default,) {final _that = this;
switch (_that) {
case _NoteCount() when $default != null:
return $default(_that.note,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteCount implements NoteCount {
  const _NoteCount({this.note, this.count});
  factory _NoteCount.fromJson(Map<String, dynamic> json) => _$NoteCountFromJson(json);

@override final  String? note;
@override final  int? count;

/// Create a copy of NoteCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteCountCopyWith<_NoteCount> get copyWith => __$NoteCountCopyWithImpl<_NoteCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteCount&&(identical(other.note, note) || other.note == note)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,note,count);

@override
String toString() {
  return 'NoteCount(note: $note, count: $count)';
}


}

/// @nodoc
abstract mixin class _$NoteCountCopyWith<$Res> implements $NoteCountCopyWith<$Res> {
  factory _$NoteCountCopyWith(_NoteCount value, $Res Function(_NoteCount) _then) = __$NoteCountCopyWithImpl;
@override @useResult
$Res call({
 String? note, int? count
});




}
/// @nodoc
class __$NoteCountCopyWithImpl<$Res>
    implements _$NoteCountCopyWith<$Res> {
  __$NoteCountCopyWithImpl(this._self, this._then);

  final _NoteCount _self;
  final $Res Function(_NoteCount) _then;

/// Create a copy of NoteCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = freezed,Object? count = freezed,}) {
  return _then(_NoteCount(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
