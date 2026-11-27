// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArticleSummary {

 String get summary; String get simplifiedVersion;
/// Create a copy of ArticleSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleSummaryCopyWith<ArticleSummary> get copyWith => _$ArticleSummaryCopyWithImpl<ArticleSummary>(this as ArticleSummary, _$identity);

  /// Serializes this ArticleSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleSummary&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.simplifiedVersion, simplifiedVersion) || other.simplifiedVersion == simplifiedVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,summary,simplifiedVersion);

@override
String toString() {
  return 'ArticleSummary(summary: $summary, simplifiedVersion: $simplifiedVersion)';
}


}

/// @nodoc
abstract mixin class $ArticleSummaryCopyWith<$Res>  {
  factory $ArticleSummaryCopyWith(ArticleSummary value, $Res Function(ArticleSummary) _then) = _$ArticleSummaryCopyWithImpl;
@useResult
$Res call({
 String summary, String simplifiedVersion
});




}
/// @nodoc
class _$ArticleSummaryCopyWithImpl<$Res>
    implements $ArticleSummaryCopyWith<$Res> {
  _$ArticleSummaryCopyWithImpl(this._self, this._then);

  final ArticleSummary _self;
  final $Res Function(ArticleSummary) _then;

/// Create a copy of ArticleSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? simplifiedVersion = null,}) {
  return _then(_self.copyWith(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,simplifiedVersion: null == simplifiedVersion ? _self.simplifiedVersion : simplifiedVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleSummary].
extension ArticleSummaryPatterns on ArticleSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleSummary value)  $default,){
final _that = this;
switch (_that) {
case _ArticleSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String summary,  String simplifiedVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleSummary() when $default != null:
return $default(_that.summary,_that.simplifiedVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String summary,  String simplifiedVersion)  $default,) {final _that = this;
switch (_that) {
case _ArticleSummary():
return $default(_that.summary,_that.simplifiedVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String summary,  String simplifiedVersion)?  $default,) {final _that = this;
switch (_that) {
case _ArticleSummary() when $default != null:
return $default(_that.summary,_that.simplifiedVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleSummary implements ArticleSummary {
  const _ArticleSummary({required this.summary, required this.simplifiedVersion});
  factory _ArticleSummary.fromJson(Map<String, dynamic> json) => _$ArticleSummaryFromJson(json);

@override final  String summary;
@override final  String simplifiedVersion;

/// Create a copy of ArticleSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleSummaryCopyWith<_ArticleSummary> get copyWith => __$ArticleSummaryCopyWithImpl<_ArticleSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleSummary&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.simplifiedVersion, simplifiedVersion) || other.simplifiedVersion == simplifiedVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,summary,simplifiedVersion);

@override
String toString() {
  return 'ArticleSummary(summary: $summary, simplifiedVersion: $simplifiedVersion)';
}


}

/// @nodoc
abstract mixin class _$ArticleSummaryCopyWith<$Res> implements $ArticleSummaryCopyWith<$Res> {
  factory _$ArticleSummaryCopyWith(_ArticleSummary value, $Res Function(_ArticleSummary) _then) = __$ArticleSummaryCopyWithImpl;
@override @useResult
$Res call({
 String summary, String simplifiedVersion
});




}
/// @nodoc
class __$ArticleSummaryCopyWithImpl<$Res>
    implements _$ArticleSummaryCopyWith<$Res> {
  __$ArticleSummaryCopyWithImpl(this._self, this._then);

  final _ArticleSummary _self;
  final $Res Function(_ArticleSummary) _then;

/// Create a copy of ArticleSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? simplifiedVersion = null,}) {
  return _then(_ArticleSummary(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,simplifiedVersion: null == simplifiedVersion ? _self.simplifiedVersion : simplifiedVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
