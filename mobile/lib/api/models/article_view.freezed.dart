// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArticleView {

 int? get id; String? get title; String? get url; String? get language; SourceView? get source; DateTime? get publishedAt; String? get cefrEstimate; int? get readingMinutes; List<SentenceView>? get sentences; List<PreloadWord>? get preload;
/// Create a copy of ArticleView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleViewCopyWith<ArticleView> get copyWith => _$ArticleViewCopyWithImpl<ArticleView>(this as ArticleView, _$identity);

  /// Serializes this ArticleView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleView&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.language, language) || other.language == language)&&(identical(other.source, source) || other.source == source)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.cefrEstimate, cefrEstimate) || other.cefrEstimate == cefrEstimate)&&(identical(other.readingMinutes, readingMinutes) || other.readingMinutes == readingMinutes)&&const DeepCollectionEquality().equals(other.sentences, sentences)&&const DeepCollectionEquality().equals(other.preload, preload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,url,language,source,publishedAt,cefrEstimate,readingMinutes,const DeepCollectionEquality().hash(sentences),const DeepCollectionEquality().hash(preload));

@override
String toString() {
  return 'ArticleView(id: $id, title: $title, url: $url, language: $language, source: $source, publishedAt: $publishedAt, cefrEstimate: $cefrEstimate, readingMinutes: $readingMinutes, sentences: $sentences, preload: $preload)';
}


}

/// @nodoc
abstract mixin class $ArticleViewCopyWith<$Res>  {
  factory $ArticleViewCopyWith(ArticleView value, $Res Function(ArticleView) _then) = _$ArticleViewCopyWithImpl;
@useResult
$Res call({
 int? id, String? title, String? url, String? language, SourceView? source, DateTime? publishedAt, String? cefrEstimate, int? readingMinutes, List<SentenceView>? sentences, List<PreloadWord>? preload
});


$SourceViewCopyWith<$Res>? get source;

}
/// @nodoc
class _$ArticleViewCopyWithImpl<$Res>
    implements $ArticleViewCopyWith<$Res> {
  _$ArticleViewCopyWithImpl(this._self, this._then);

  final ArticleView _self;
  final $Res Function(ArticleView) _then;

/// Create a copy of ArticleView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? url = freezed,Object? language = freezed,Object? source = freezed,Object? publishedAt = freezed,Object? cefrEstimate = freezed,Object? readingMinutes = freezed,Object? sentences = freezed,Object? preload = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceView?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cefrEstimate: freezed == cefrEstimate ? _self.cefrEstimate : cefrEstimate // ignore: cast_nullable_to_non_nullable
as String?,readingMinutes: freezed == readingMinutes ? _self.readingMinutes : readingMinutes // ignore: cast_nullable_to_non_nullable
as int?,sentences: freezed == sentences ? _self.sentences : sentences // ignore: cast_nullable_to_non_nullable
as List<SentenceView>?,preload: freezed == preload ? _self.preload : preload // ignore: cast_nullable_to_non_nullable
as List<PreloadWord>?,
  ));
}
/// Create a copy of ArticleView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceViewCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SourceViewCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [ArticleView].
extension ArticleViewPatterns on ArticleView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleView value)  $default,){
final _that = this;
switch (_that) {
case _ArticleView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleView value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? title,  String? url,  String? language,  SourceView? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  List<SentenceView>? sentences,  List<PreloadWord>? preload)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleView() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.language,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.sentences,_that.preload);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? title,  String? url,  String? language,  SourceView? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  List<SentenceView>? sentences,  List<PreloadWord>? preload)  $default,) {final _that = this;
switch (_that) {
case _ArticleView():
return $default(_that.id,_that.title,_that.url,_that.language,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.sentences,_that.preload);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? title,  String? url,  String? language,  SourceView? source,  DateTime? publishedAt,  String? cefrEstimate,  int? readingMinutes,  List<SentenceView>? sentences,  List<PreloadWord>? preload)?  $default,) {final _that = this;
switch (_that) {
case _ArticleView() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.language,_that.source,_that.publishedAt,_that.cefrEstimate,_that.readingMinutes,_that.sentences,_that.preload);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleView implements ArticleView {
  const _ArticleView({this.id, this.title, this.url, this.language, this.source, this.publishedAt, this.cefrEstimate, this.readingMinutes, final  List<SentenceView>? sentences, final  List<PreloadWord>? preload}): _sentences = sentences,_preload = preload;
  factory _ArticleView.fromJson(Map<String, dynamic> json) => _$ArticleViewFromJson(json);

@override final  int? id;
@override final  String? title;
@override final  String? url;
@override final  String? language;
@override final  SourceView? source;
@override final  DateTime? publishedAt;
@override final  String? cefrEstimate;
@override final  int? readingMinutes;
 final  List<SentenceView>? _sentences;
@override List<SentenceView>? get sentences {
  final value = _sentences;
  if (value == null) return null;
  if (_sentences is EqualUnmodifiableListView) return _sentences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<PreloadWord>? _preload;
@override List<PreloadWord>? get preload {
  final value = _preload;
  if (value == null) return null;
  if (_preload is EqualUnmodifiableListView) return _preload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ArticleView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleViewCopyWith<_ArticleView> get copyWith => __$ArticleViewCopyWithImpl<_ArticleView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleView&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.language, language) || other.language == language)&&(identical(other.source, source) || other.source == source)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.cefrEstimate, cefrEstimate) || other.cefrEstimate == cefrEstimate)&&(identical(other.readingMinutes, readingMinutes) || other.readingMinutes == readingMinutes)&&const DeepCollectionEquality().equals(other._sentences, _sentences)&&const DeepCollectionEquality().equals(other._preload, _preload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,url,language,source,publishedAt,cefrEstimate,readingMinutes,const DeepCollectionEquality().hash(_sentences),const DeepCollectionEquality().hash(_preload));

@override
String toString() {
  return 'ArticleView(id: $id, title: $title, url: $url, language: $language, source: $source, publishedAt: $publishedAt, cefrEstimate: $cefrEstimate, readingMinutes: $readingMinutes, sentences: $sentences, preload: $preload)';
}


}

/// @nodoc
abstract mixin class _$ArticleViewCopyWith<$Res> implements $ArticleViewCopyWith<$Res> {
  factory _$ArticleViewCopyWith(_ArticleView value, $Res Function(_ArticleView) _then) = __$ArticleViewCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? title, String? url, String? language, SourceView? source, DateTime? publishedAt, String? cefrEstimate, int? readingMinutes, List<SentenceView>? sentences, List<PreloadWord>? preload
});


@override $SourceViewCopyWith<$Res>? get source;

}
/// @nodoc
class __$ArticleViewCopyWithImpl<$Res>
    implements _$ArticleViewCopyWith<$Res> {
  __$ArticleViewCopyWithImpl(this._self, this._then);

  final _ArticleView _self;
  final $Res Function(_ArticleView) _then;

/// Create a copy of ArticleView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? url = freezed,Object? language = freezed,Object? source = freezed,Object? publishedAt = freezed,Object? cefrEstimate = freezed,Object? readingMinutes = freezed,Object? sentences = freezed,Object? preload = freezed,}) {
  return _then(_ArticleView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceView?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cefrEstimate: freezed == cefrEstimate ? _self.cefrEstimate : cefrEstimate // ignore: cast_nullable_to_non_nullable
as String?,readingMinutes: freezed == readingMinutes ? _self.readingMinutes : readingMinutes // ignore: cast_nullable_to_non_nullable
as int?,sentences: freezed == sentences ? _self._sentences : sentences // ignore: cast_nullable_to_non_nullable
as List<SentenceView>?,preload: freezed == preload ? _self._preload : preload // ignore: cast_nullable_to_non_nullable
as List<PreloadWord>?,
  ));
}

/// Create a copy of ArticleView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceViewCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SourceViewCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

// dart format on
