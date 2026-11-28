// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionView {

 int? get index; String? get question; String? get questionTranslation; List<String>? get options;
/// Create a copy of QuestionView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionViewCopyWith<QuestionView> get copyWith => _$QuestionViewCopyWithImpl<QuestionView>(this as QuestionView, _$identity);

  /// Serializes this QuestionView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionView&&(identical(other.index, index) || other.index == index)&&(identical(other.question, question) || other.question == question)&&(identical(other.questionTranslation, questionTranslation) || other.questionTranslation == questionTranslation)&&const DeepCollectionEquality().equals(other.options, options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,question,questionTranslation,const DeepCollectionEquality().hash(options));

@override
String toString() {
  return 'QuestionView(index: $index, question: $question, questionTranslation: $questionTranslation, options: $options)';
}


}

/// @nodoc
abstract mixin class $QuestionViewCopyWith<$Res>  {
  factory $QuestionViewCopyWith(QuestionView value, $Res Function(QuestionView) _then) = _$QuestionViewCopyWithImpl;
@useResult
$Res call({
 int? index, String? question, String? questionTranslation, List<String>? options
});




}
/// @nodoc
class _$QuestionViewCopyWithImpl<$Res>
    implements $QuestionViewCopyWith<$Res> {
  _$QuestionViewCopyWithImpl(this._self, this._then);

  final QuestionView _self;
  final $Res Function(QuestionView) _then;

/// Create a copy of QuestionView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = freezed,Object? question = freezed,Object? questionTranslation = freezed,Object? options = freezed,}) {
  return _then(_self.copyWith(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String?,questionTranslation: freezed == questionTranslation ? _self.questionTranslation : questionTranslation // ignore: cast_nullable_to_non_nullable
as String?,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionView].
extension QuestionViewPatterns on QuestionView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionView value)  $default,){
final _that = this;
switch (_that) {
case _QuestionView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionView value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? index,  String? question,  String? questionTranslation,  List<String>? options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionView() when $default != null:
return $default(_that.index,_that.question,_that.questionTranslation,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? index,  String? question,  String? questionTranslation,  List<String>? options)  $default,) {final _that = this;
switch (_that) {
case _QuestionView():
return $default(_that.index,_that.question,_that.questionTranslation,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? index,  String? question,  String? questionTranslation,  List<String>? options)?  $default,) {final _that = this;
switch (_that) {
case _QuestionView() when $default != null:
return $default(_that.index,_that.question,_that.questionTranslation,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionView implements QuestionView {
  const _QuestionView({this.index, this.question, this.questionTranslation, final  List<String>? options}): _options = options;
  factory _QuestionView.fromJson(Map<String, dynamic> json) => _$QuestionViewFromJson(json);

@override final  int? index;
@override final  String? question;
@override final  String? questionTranslation;
 final  List<String>? _options;
@override List<String>? get options {
  final value = _options;
  if (value == null) return null;
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of QuestionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionViewCopyWith<_QuestionView> get copyWith => __$QuestionViewCopyWithImpl<_QuestionView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionView&&(identical(other.index, index) || other.index == index)&&(identical(other.question, question) || other.question == question)&&(identical(other.questionTranslation, questionTranslation) || other.questionTranslation == questionTranslation)&&const DeepCollectionEquality().equals(other._options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,question,questionTranslation,const DeepCollectionEquality().hash(_options));

@override
String toString() {
  return 'QuestionView(index: $index, question: $question, questionTranslation: $questionTranslation, options: $options)';
}


}

/// @nodoc
abstract mixin class _$QuestionViewCopyWith<$Res> implements $QuestionViewCopyWith<$Res> {
  factory _$QuestionViewCopyWith(_QuestionView value, $Res Function(_QuestionView) _then) = __$QuestionViewCopyWithImpl;
@override @useResult
$Res call({
 int? index, String? question, String? questionTranslation, List<String>? options
});




}
/// @nodoc
class __$QuestionViewCopyWithImpl<$Res>
    implements _$QuestionViewCopyWith<$Res> {
  __$QuestionViewCopyWithImpl(this._self, this._then);

  final _QuestionView _self;
  final $Res Function(_QuestionView) _then;

/// Create a copy of QuestionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? question = freezed,Object? questionTranslation = freezed,Object? options = freezed,}) {
  return _then(_QuestionView(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String?,questionTranslation: freezed == questionTranslation ? _self.questionTranslation : questionTranslation // ignore: cast_nullable_to_non_nullable
as String?,options: freezed == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
