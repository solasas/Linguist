// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TurnResult {

 MessageView? get learner; MessageView? get tutor;
/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnResultCopyWith<TurnResult> get copyWith => _$TurnResultCopyWithImpl<TurnResult>(this as TurnResult, _$identity);

  /// Serializes this TurnResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnResult&&(identical(other.learner, learner) || other.learner == learner)&&(identical(other.tutor, tutor) || other.tutor == tutor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,learner,tutor);

@override
String toString() {
  return 'TurnResult(learner: $learner, tutor: $tutor)';
}


}

/// @nodoc
abstract mixin class $TurnResultCopyWith<$Res>  {
  factory $TurnResultCopyWith(TurnResult value, $Res Function(TurnResult) _then) = _$TurnResultCopyWithImpl;
@useResult
$Res call({
 MessageView? learner, MessageView? tutor
});


$MessageViewCopyWith<$Res>? get learner;$MessageViewCopyWith<$Res>? get tutor;

}
/// @nodoc
class _$TurnResultCopyWithImpl<$Res>
    implements $TurnResultCopyWith<$Res> {
  _$TurnResultCopyWithImpl(this._self, this._then);

  final TurnResult _self;
  final $Res Function(TurnResult) _then;

/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? learner = freezed,Object? tutor = freezed,}) {
  return _then(_self.copyWith(
learner: freezed == learner ? _self.learner : learner // ignore: cast_nullable_to_non_nullable
as MessageView?,tutor: freezed == tutor ? _self.tutor : tutor // ignore: cast_nullable_to_non_nullable
as MessageView?,
  ));
}
/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get learner {
    if (_self.learner == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.learner!, (value) {
    return _then(_self.copyWith(learner: value));
  });
}/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get tutor {
    if (_self.tutor == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.tutor!, (value) {
    return _then(_self.copyWith(tutor: value));
  });
}
}


/// Adds pattern-matching-related methods to [TurnResult].
extension TurnResultPatterns on TurnResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnResult value)  $default,){
final _that = this;
switch (_that) {
case _TurnResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnResult value)?  $default,){
final _that = this;
switch (_that) {
case _TurnResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MessageView? learner,  MessageView? tutor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnResult() when $default != null:
return $default(_that.learner,_that.tutor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MessageView? learner,  MessageView? tutor)  $default,) {final _that = this;
switch (_that) {
case _TurnResult():
return $default(_that.learner,_that.tutor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MessageView? learner,  MessageView? tutor)?  $default,) {final _that = this;
switch (_that) {
case _TurnResult() when $default != null:
return $default(_that.learner,_that.tutor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnResult implements TurnResult {
  const _TurnResult({this.learner, this.tutor});
  factory _TurnResult.fromJson(Map<String, dynamic> json) => _$TurnResultFromJson(json);

@override final  MessageView? learner;
@override final  MessageView? tutor;

/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnResultCopyWith<_TurnResult> get copyWith => __$TurnResultCopyWithImpl<_TurnResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnResult&&(identical(other.learner, learner) || other.learner == learner)&&(identical(other.tutor, tutor) || other.tutor == tutor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,learner,tutor);

@override
String toString() {
  return 'TurnResult(learner: $learner, tutor: $tutor)';
}


}

/// @nodoc
abstract mixin class _$TurnResultCopyWith<$Res> implements $TurnResultCopyWith<$Res> {
  factory _$TurnResultCopyWith(_TurnResult value, $Res Function(_TurnResult) _then) = __$TurnResultCopyWithImpl;
@override @useResult
$Res call({
 MessageView? learner, MessageView? tutor
});


@override $MessageViewCopyWith<$Res>? get learner;@override $MessageViewCopyWith<$Res>? get tutor;

}
/// @nodoc
class __$TurnResultCopyWithImpl<$Res>
    implements _$TurnResultCopyWith<$Res> {
  __$TurnResultCopyWithImpl(this._self, this._then);

  final _TurnResult _self;
  final $Res Function(_TurnResult) _then;

/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? learner = freezed,Object? tutor = freezed,}) {
  return _then(_TurnResult(
learner: freezed == learner ? _self.learner : learner // ignore: cast_nullable_to_non_nullable
as MessageView?,tutor: freezed == tutor ? _self.tutor : tutor // ignore: cast_nullable_to_non_nullable
as MessageView?,
  ));
}

/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get learner {
    if (_self.learner == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.learner!, (value) {
    return _then(_self.copyWith(learner: value));
  });
}/// Create a copy of TurnResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get tutor {
    if (_self.tutor == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.tutor!, (value) {
    return _then(_self.copyWith(tutor: value));
  });
}
}

// dart format on
