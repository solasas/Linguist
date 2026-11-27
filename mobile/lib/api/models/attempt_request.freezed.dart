// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attempt_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttemptRequest {

 Answers get answers;
/// Create a copy of AttemptRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttemptRequestCopyWith<AttemptRequest> get copyWith => _$AttemptRequestCopyWithImpl<AttemptRequest>(this as AttemptRequest, _$identity);

  /// Serializes this AttemptRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttemptRequest&&(identical(other.answers, answers) || other.answers == answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,answers);

@override
String toString() {
  return 'AttemptRequest(answers: $answers)';
}


}

/// @nodoc
abstract mixin class $AttemptRequestCopyWith<$Res>  {
  factory $AttemptRequestCopyWith(AttemptRequest value, $Res Function(AttemptRequest) _then) = _$AttemptRequestCopyWithImpl;
@useResult
$Res call({
 Answers answers
});


$AnswersCopyWith<$Res> get answers;

}
/// @nodoc
class _$AttemptRequestCopyWithImpl<$Res>
    implements $AttemptRequestCopyWith<$Res> {
  _$AttemptRequestCopyWithImpl(this._self, this._then);

  final AttemptRequest _self;
  final $Res Function(AttemptRequest) _then;

/// Create a copy of AttemptRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answers = null,}) {
  return _then(_self.copyWith(
answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Answers,
  ));
}
/// Create a copy of AttemptRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswersCopyWith<$Res> get answers {
  
  return $AnswersCopyWith<$Res>(_self.answers, (value) {
    return _then(_self.copyWith(answers: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttemptRequest].
extension AttemptRequestPatterns on AttemptRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttemptRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttemptRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttemptRequest value)  $default,){
final _that = this;
switch (_that) {
case _AttemptRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttemptRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AttemptRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Answers answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttemptRequest() when $default != null:
return $default(_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Answers answers)  $default,) {final _that = this;
switch (_that) {
case _AttemptRequest():
return $default(_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Answers answers)?  $default,) {final _that = this;
switch (_that) {
case _AttemptRequest() when $default != null:
return $default(_that.answers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttemptRequest implements AttemptRequest {
  const _AttemptRequest({required this.answers});
  factory _AttemptRequest.fromJson(Map<String, dynamic> json) => _$AttemptRequestFromJson(json);

@override final  Answers answers;

/// Create a copy of AttemptRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttemptRequestCopyWith<_AttemptRequest> get copyWith => __$AttemptRequestCopyWithImpl<_AttemptRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttemptRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttemptRequest&&(identical(other.answers, answers) || other.answers == answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,answers);

@override
String toString() {
  return 'AttemptRequest(answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$AttemptRequestCopyWith<$Res> implements $AttemptRequestCopyWith<$Res> {
  factory _$AttemptRequestCopyWith(_AttemptRequest value, $Res Function(_AttemptRequest) _then) = __$AttemptRequestCopyWithImpl;
@override @useResult
$Res call({
 Answers answers
});


@override $AnswersCopyWith<$Res> get answers;

}
/// @nodoc
class __$AttemptRequestCopyWithImpl<$Res>
    implements _$AttemptRequestCopyWith<$Res> {
  __$AttemptRequestCopyWithImpl(this._self, this._then);

  final _AttemptRequest _self;
  final $Res Function(_AttemptRequest) _then;

/// Create a copy of AttemptRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answers = null,}) {
  return _then(_AttemptRequest(
answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Answers,
  ));
}

/// Create a copy of AttemptRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswersCopyWith<$Res> get answers {
  
  return $AnswersCopyWith<$Res>(_self.answers, (value) {
    return _then(_self.copyWith(answers: value));
  });
}
}

// dart format on
