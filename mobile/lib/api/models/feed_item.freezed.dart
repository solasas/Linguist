// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedItem {

 int? get id; String? get title; String? get source; DateTime? get publishedAt; String? get cefrEstimate; int? get readingMinutes; String? get teaser; String? get topic; int? get knownPercent; int? get newWordCount; int? get sources; int? get openedVersions;
/// Create a copy of FeedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedItemCopyWith<FeedItem> get copyWith => _$FeedItemCopyWithImpl<FeedItem>(this as FeedItem, _$identity);

  /// Serializes this FeedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.source, source) || other.source == source)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.cefrEstimate, cefrEstimate) || other.cefrEstimate == cefrEstimate)&&(identical(other.readingMinutes, readingMinutes) || other.readingMinutes == readingMinutes)&&(identical(other.teaser, teaser) || other.teaser == teaser)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.knownPercent, knownPercent) || other.knownPercent == knownPercent)&&(identical(other.newWordCount, newWordCount) || other.newWordCount == newWordCount)&&(identical(other.sources, sources) || other.sources == sources)&&(identical(other.openedVersions, openedVersions) || other.openedVersions == openedVersions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,source,publishedAt,cefrEstimate,readingMinutes,teaser,topic,knownPercent,newWordCount,sources,openedVersions);

@override
String toString() {
  return 'FeedItem(id: $id, title: $title, source: $source, publishedAt: $publishedAt, cefrEstimate: $cefrEstimate, readingMinutes: $readingMinutes, teaser: $teaser, topic: $topic, knownPercent: $knownPercent, newWordCount: $newWordCount, sources: $sources, openedVersions: $openedVersions)';
}


}

/// @nodoc
abstract mixin class $FeedItemCopyWith<$Res>  {
  factory $FeedItemCopyWith(FeedItem value, $Res Function(FeedItem) _then) = _$FeedItemCopyWithImpl;
@useResult
$Res call({
 int? id, String? title, String? source, DateTime? publishedAt, String? cefrEstimate, int? readingMinutes, String? teaser, String? topic, int? knownPercent, int? newWordCount, int? sources, int? openedVersions
});




}
/// @nodoc
class _$FeedItemCopyWithImpl<$Res>
    implements $FeedItemCopyWith<$Res> {
  _$FeedItemCopyWithImpl(this._self, this._then);

  final FeedItem _self;
  final $Res Function(FeedItem) _then;

/// Create a copy of FeedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? source = freezed,Object? publishedAt = freezed,Object? cefrEstimate = freezed,Object? readingMinutes = freezed,Object? teaser = freezed,Object? topic = freezed,Object? knownPercent = freezed,Object? newWordCount = freezed,Object? sources = freezed,Object? openedVersions = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cefrEstimate: freezed == cefrEstimate ? _self.cefrEstimate : cefrEstimate // ignore: cast_nullable_to_non_nullable
as String?,readingMinutes: freezed == readingMinutes ? _self.readingMinutes : readingMinutes // ignore: cast_nullable_to_non_nullable
as int?,teaser: freezed == teaser ? _self.teaser : teaser // ignore: cast_nullable_to_non_nullable
as String?,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,knownPercent: freezed == knownPercent ? _self.knownPercent : knownPercent // ignore: cast_nullable_to_non_nullable
as int?,newWordCount: freezed == newWordCount ? _self.newWordCount : newWordCount // ignore: cast_nullable_to_non_nullable
as int?,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as int?,openedVersions: freezed == openedVersions ? _self.openedVersions : openedVersions // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedItem].
extension FeedItemPatterns on FeedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedItem value)  $default,){
final _that = this;
switch (_that) {
case _FeedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedItem value)?  $default,){
final _that = this;
switch (_that) {
case _FeedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? title,  String? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  String? teaser,  String? topic,  int? knownPercent,  int? newWordCount,  int? sources,  int? openedVersions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedItem() when $default != null:
return $default(_that.id,_that.title,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.teaser,_that.topic,_that.knownPercent,_that.newWordCount,_that.sources,_that.openedVersions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? title,  String? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  String? teaser,  String? topic,  int? knownPercent,  int? newWordCount,  int? sources,  int? openedVersions)  $default,) {final _that = this;
switch (_that) {
case _FeedItem():
return $default(_that.id,_that.title,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.teaser,_that.topic,_that.knownPercent,_that.newWordCount,_that.sources,_that.openedVersions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? title,  String? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  String? teaser,  String? topic,  int? knownPercent,  int? newWordCount,  int? sources,  int? openedVersions)?  $default,) {final _that = this;
switch (_that) {
case _FeedItem() when $default != null:
return $default(_that.id,_that.title,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.teaser,_that.topic,_that.knownPercent,_that.newWordCount,_that.sources,_that.openedVersions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedItem implements FeedItem {
  const _FeedItem({this.id, this.title, this.source, this.publishedAt, this.cefrEstimate, this.readingMinutes, this.teaser, this.topic, this.knownPercent, this.newWordCount, this.sources, this.openedVersions});
  factory _FeedItem.fromJson(Map<String, dynamic> json) => _$FeedItemFromJson(json);

@override final  int? id;
@override final  String? title;
@override final  String? source;
@override final  DateTime? publishedAt;
@override final  String? cefrEstimate;
@override final  int? readingMinutes;
@override final  String? teaser;
@override final  String? topic;
@override final  int? knownPercent;
@override final  int? newWordCount;
@override final  int? sources;
@override final  int? openedVersions;

/// Create a copy of FeedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedItemCopyWith<_FeedItem> get copyWith => __$FeedItemCopyWithImpl<_FeedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.source, source) || other.source == source)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.cefrEstimate, cefrEstimate) || other.cefrEstimate == cefrEstimate)&&(identical(other.readingMinutes, readingMinutes) || other.readingMinutes == readingMinutes)&&(identical(other.teaser, teaser) || other.teaser == teaser)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.knownPercent, knownPercent) || other.knownPercent == knownPercent)&&(identical(other.newWordCount, newWordCount) || other.newWordCount == newWordCount)&&(identical(other.sources, sources) || other.sources == sources)&&(identical(other.openedVersions, openedVersions) || other.openedVersions == openedVersions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,source,publishedAt,cefrEstimate,readingMinutes,teaser,topic,knownPercent,newWordCount,sources,openedVersions);

@override
String toString() {
  return 'FeedItem(id: $id, title: $title, source: $source, publishedAt: $publishedAt, cefrEstimate: $cefrEstimate, readingMinutes: $readingMinutes, teaser: $teaser, topic: $topic, knownPercent: $knownPercent, newWordCount: $newWordCount, sources: $sources, openedVersions: $openedVersions)';
}


}

/// @nodoc
abstract mixin class _$FeedItemCopyWith<$Res> implements $FeedItemCopyWith<$Res> {
  factory _$FeedItemCopyWith(_FeedItem value, $Res Function(_FeedItem) _then) = __$FeedItemCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? title, String? source, DateTime? publishedAt, String? cefrEstimate, int? readingMinutes, String? teaser, String? topic, int? knownPercent, int? newWordCount, int? sources, int? openedVersions
});




}
/// @nodoc
class __$FeedItemCopyWithImpl<$Res>
    implements _$FeedItemCopyWith<$Res> {
  __$FeedItemCopyWithImpl(this._self, this._then);

  final _FeedItem _self;
  final $Res Function(_FeedItem) _then;

/// Create a copy of FeedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? source = freezed,Object? publishedAt = freezed,Object? cefrEstimate = freezed,Object? readingMinutes = freezed,Object? teaser = freezed,Object? topic = freezed,Object? knownPercent = freezed,Object? newWordCount = freezed,Object? sources = freezed,Object? openedVersions = freezed,}) {
  return _then(_FeedItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cefrEstimate: freezed == cefrEstimate ? _self.cefrEstimate : cefrEstimate // ignore: cast_nullable_to_non_nullable
as String?,readingMinutes: freezed == readingMinutes ? _self.readingMinutes : readingMinutes // ignore: cast_nullable_to_non_nullable
as int?,teaser: freezed == teaser ? _self.teaser : teaser // ignore: cast_nullable_to_non_nullable
as String?,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,knownPercent: freezed == knownPercent ? _self.knownPercent : knownPercent // ignore: cast_nullable_to_non_nullable
as int?,newWordCount: freezed == newWordCount ? _self.newWordCount : newWordCount // ignore: cast_nullable_to_non_nullable
as int?,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as int?,openedVersions: freezed == openedVersions ? _self.openedVersions : openedVersions // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
