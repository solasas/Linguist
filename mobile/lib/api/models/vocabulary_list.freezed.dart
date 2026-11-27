// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocabulary_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabularyList {

 List<VocabularyWord>? get words; int? get dueCount;
/// Create a copy of VocabularyList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabularyListCopyWith<VocabularyList> get copyWith => _$VocabularyListCopyWithImpl<VocabularyList>(this as VocabularyList, _$identity);

  /// Serializes this VocabularyList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabularyList&&const DeepCollectionEquality().equals(other.words, words)&&(identical(other.dueCount, dueCount) || other.dueCount == dueCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(words),dueCount);

@override
String toString() {
  return 'VocabularyList(words: $words, dueCount: $dueCount)';
}


}

/// @nodoc
abstract mixin class $VocabularyListCopyWith<$Res>  {
  factory $VocabularyListCopyWith(VocabularyList value, $Res Function(VocabularyList) _then) = _$VocabularyListCopyWithImpl;
@useResult
$Res call({
 List<VocabularyWord>? words, int? dueCount
});




}
/// @nodoc
class _$VocabularyListCopyWithImpl<$Res>
    implements $VocabularyListCopyWith<$Res> {
  _$VocabularyListCopyWithImpl(this._self, this._then);

  final VocabularyList _self;
  final $Res Function(VocabularyList) _then;

/// Create a copy of VocabularyList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? words = freezed,Object? dueCount = freezed,}) {
  return _then(_self.copyWith(
words: freezed == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as List<VocabularyWord>?,dueCount: freezed == dueCount ? _self.dueCount : dueCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [VocabularyList].
extension VocabularyListPatterns on VocabularyList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabularyList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabularyList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabularyList value)  $default,){
final _that = this;
switch (_that) {
case _VocabularyList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabularyList value)?  $default,){
final _that = this;
switch (_that) {
case _VocabularyList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VocabularyWord>? words,  int? dueCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabularyList() when $default != null:
return $default(_that.words,_that.dueCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VocabularyWord>? words,  int? dueCount)  $default,) {final _that = this;
switch (_that) {
case _VocabularyList():
return $default(_that.words,_that.dueCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VocabularyWord>? words,  int? dueCount)?  $default,) {final _that = this;
switch (_that) {
case _VocabularyList() when $default != null:
return $default(_that.words,_that.dueCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VocabularyList implements VocabularyList {
  const _VocabularyList({final  List<VocabularyWord>? words, this.dueCount}): _words = words;
  factory _VocabularyList.fromJson(Map<String, dynamic> json) => _$VocabularyListFromJson(json);

 final  List<VocabularyWord>? _words;
@override List<VocabularyWord>? get words {
  final value = _words;
  if (value == null) return null;
  if (_words is EqualUnmodifiableListView) return _words;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? dueCount;

/// Create a copy of VocabularyList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabularyListCopyWith<_VocabularyList> get copyWith => __$VocabularyListCopyWithImpl<_VocabularyList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VocabularyListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabularyList&&const DeepCollectionEquality().equals(other._words, _words)&&(identical(other.dueCount, dueCount) || other.dueCount == dueCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_words),dueCount);

@override
String toString() {
  return 'VocabularyList(words: $words, dueCount: $dueCount)';
}


}

/// @nodoc
abstract mixin class _$VocabularyListCopyWith<$Res> implements $VocabularyListCopyWith<$Res> {
  factory _$VocabularyListCopyWith(_VocabularyList value, $Res Function(_VocabularyList) _then) = __$VocabularyListCopyWithImpl;
@override @useResult
$Res call({
 List<VocabularyWord>? words, int? dueCount
});




}
/// @nodoc
class __$VocabularyListCopyWithImpl<$Res>
    implements _$VocabularyListCopyWith<$Res> {
  __$VocabularyListCopyWithImpl(this._self, this._then);

  final _VocabularyList _self;
  final $Res Function(_VocabularyList) _then;

/// Create a copy of VocabularyList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? words = freezed,Object? dueCount = freezed,}) {
  return _then(_VocabularyList(
words: freezed == words ? _self._words : words // ignore: cast_nullable_to_non_nullable
as List<VocabularyWord>?,dueCount: freezed == dueCount ? _self.dueCount : dueCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
