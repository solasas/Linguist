// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_version.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoryVersion {

 int? get id; String? get title; String? get source; DateTime? get publishedAt; String? get cefrEstimate; int? get readingMinutes; int? get knownPercent; int? get newWordCount; bool? get opened;
/// Create a copy of StoryVersion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryVersionCopyWith<StoryVersion> get copyWith => _$StoryVersionCopyWithImpl<StoryVersion>(this as StoryVersion, _$identity);

  /// Serializes this StoryVersion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryVersion&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.source, source) || other.source == source)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.cefrEstimate, cefrEstimate) || other.cefrEstimate == cefrEstimate)&&(identical(other.readingMinutes, readingMinutes) || other.readingMinutes == readingMinutes)&&(identical(other.knownPercent, knownPercent) || other.knownPercent == knownPercent)&&(identical(other.newWordCount, newWordCount) || other.newWordCount == newWordCount)&&(identical(other.opened, opened) || other.opened == opened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,source,publishedAt,cefrEstimate,readingMinutes,knownPercent,newWordCount,opened);

@override
String toString() {
  return 'StoryVersion(id: $id, title: $title, source: $source, publishedAt: $publishedAt, cefrEstimate: $cefrEstimate, readingMinutes: $readingMinutes, knownPercent: $knownPercent, newWordCount: $newWordCount, opened: $opened)';
}


}

/// @nodoc
abstract mixin class $StoryVersionCopyWith<$Res>  {
  factory $StoryVersionCopyWith(StoryVersion value, $Res Function(StoryVersion) _then) = _$StoryVersionCopyWithImpl;
@useResult
$Res call({
 int? id, String? title, String? source, DateTime? publishedAt, String? cefrEstimate, int? readingMinutes, int? knownPercent, int? newWordCount, bool? opened
});




}
/// @nodoc
class _$StoryVersionCopyWithImpl<$Res>
    implements $StoryVersionCopyWith<$Res> {
  _$StoryVersionCopyWithImpl(this._self, this._then);

  final StoryVersion _self;
  final $Res Function(StoryVersion) _then;

/// Create a copy of StoryVersion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? source = freezed,Object? publishedAt = freezed,Object? cefrEstimate = freezed,Object? readingMinutes = freezed,Object? knownPercent = freezed,Object? newWordCount = freezed,Object? opened = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cefrEstimate: freezed == cefrEstimate ? _self.cefrEstimate : cefrEstimate // ignore: cast_nullable_to_non_nullable
as String?,readingMinutes: freezed == readingMinutes ? _self.readingMinutes : readingMinutes // ignore: cast_nullable_to_non_nullable
as int?,knownPercent: freezed == knownPercent ? _self.knownPercent : knownPercent // ignore: cast_nullable_to_non_nullable
as int?,newWordCount: freezed == newWordCount ? _self.newWordCount : newWordCount // ignore: cast_nullable_to_non_nullable
as int?,opened: freezed == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryVersion].
extension StoryVersionPatterns on StoryVersion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryVersion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryVersion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryVersion value)  $default,){
final _that = this;
switch (_that) {
case _StoryVersion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryVersion value)?  $default,){
final _that = this;
switch (_that) {
case _StoryVersion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? title,  String? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  int? knownPercent,  int? newWordCount,  bool? opened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryVersion() when $default != null:
return $default(_that.id,_that.title,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.knownPercent,_that.newWordCount,_that.opened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? title,  String? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  int? knownPercent,  int? newWordCount,  bool? opened)  $default,) {final _that = this;
switch (_that) {
case _StoryVersion():
return $default(_that.id,_that.title,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.knownPercent,_that.newWordCount,_that.opened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? title,  String? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  int? knownPercent,  int? newWordCount,  bool? opened)?  $default,) {final _that = this;
switch (_that) {
case _StoryVersion() when $default != null:
return $default(_that.id,_that.title,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.knownPercent,_that.newWordCount,_that.opened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryVersion implements StoryVersion {
  const _StoryVersion({this.id, this.title, this.source, this.publishedAt, this.cefrEstimate, this.readingMinutes, this.knownPercent, this.newWordCount, this.opened});
  factory _StoryVersion.fromJson(Map<String, dynamic> json) => _$StoryVersionFromJson(json);

@override final  int? id;
@override final  String? title;
@override final  String? source;
@override final  DateTime? publishedAt;
@override final  String? cefrEstimate;
@override final  int? readingMinutes;
@override final  int? knownPercent;
@override final  int? newWordCount;
@override final  bool? opened;

/// Create a copy of StoryVersion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryVersionCopyWith<_StoryVersion> get copyWith => __$StoryVersionCopyWithImpl<_StoryVersion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryVersionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryVersion&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.source, source) || other.source == source)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.cefrEstimate, cefrEstimate) || other.cefrEstimate == cefrEstimate)&&(identical(other.readingMinutes, readingMinutes) || other.readingMinutes == readingMinutes)&&(identical(other.knownPercent, knownPercent) || other.knownPercent == knownPercent)&&(identical(other.newWordCount, newWordCount) || other.newWordCount == newWordCount)&&(identical(other.opened, opened) || other.opened == opened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,source,publishedAt,cefrEstimate,readingMinutes,knownPercent,newWordCount,opened);

@override
String toString() {
  return 'StoryVersion(id: $id, title: $title, source: $source, publishedAt: $publishedAt, cefrEstimate: $cefrEstimate, readingMinutes: $readingMinutes, knownPercent: $knownPercent, newWordCount: $newWordCount, opened: $opened)';
}


}

/// @nodoc
abstract mixin class _$StoryVersionCopyWith<$Res> implements $StoryVersionCopyWith<$Res> {
  factory _$StoryVersionCopyWith(_StoryVersion value, $Res Function(_StoryVersion) _then) = __$StoryVersionCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? title, String? source, DateTime? publishedAt, String? cefrEstimate, int? readingMinutes, int? knownPercent, int? newWordCount, bool? opened
});




}
/// @nodoc
class __$StoryVersionCopyWithImpl<$Res>
    implements _$StoryVersionCopyWith<$Res> {
  __$StoryVersionCopyWithImpl(this._self, this._then);

  final _StoryVersion _self;
  final $Res Function(_StoryVersion) _then;

/// Create a copy of StoryVersion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? source = freezed,Object? publishedAt = freezed,Object? cefrEstimate = freezed,Object? readingMinutes = freezed,Object? knownPercent = freezed,Object? newWordCount = freezed,Object? opened = freezed,}) {
  return _then(_StoryVersion(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cefrEstimate: freezed == cefrEstimate ? _self.cefrEstimate : cefrEstimate // ignore: cast_nullable_to_non_nullable
as String?,readingMinutes: freezed == readingMinutes ? _self.readingMinutes : readingMinutes // ignore: cast_nullable_to_non_nullable
as int?,knownPercent: freezed == knownPercent ? _self.knownPercent : knownPercent // ignore: cast_nullable_to_non_nullable
as int?,newWordCount: freezed == newWordCount ? _self.newWordCount : newWordCount // ignore: cast_nullable_to_non_nullable
as int?,opened: freezed == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
