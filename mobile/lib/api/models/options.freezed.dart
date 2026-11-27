// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Options {

 List<String>? get explanationLanguages; List<String>? get interfaceLanguages; List<String>? get targetLanguages; List<OptionsCefrLevels>? get cefrLevels; List<String>? get interestSuggestions; int? get minDailyGoalMinutes; int? get maxDailyGoalMinutes;
/// Create a copy of Options
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionsCopyWith<Options> get copyWith => _$OptionsCopyWithImpl<Options>(this as Options, _$identity);

  /// Serializes this Options to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Options&&const DeepCollectionEquality().equals(other.explanationLanguages, explanationLanguages)&&const DeepCollectionEquality().equals(other.interfaceLanguages, interfaceLanguages)&&const DeepCollectionEquality().equals(other.targetLanguages, targetLanguages)&&const DeepCollectionEquality().equals(other.cefrLevels, cefrLevels)&&const DeepCollectionEquality().equals(other.interestSuggestions, interestSuggestions)&&(identical(other.minDailyGoalMinutes, minDailyGoalMinutes) || other.minDailyGoalMinutes == minDailyGoalMinutes)&&(identical(other.maxDailyGoalMinutes, maxDailyGoalMinutes) || other.maxDailyGoalMinutes == maxDailyGoalMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(explanationLanguages),const DeepCollectionEquality().hash(interfaceLanguages),const DeepCollectionEquality().hash(targetLanguages),const DeepCollectionEquality().hash(cefrLevels),const DeepCollectionEquality().hash(interestSuggestions),minDailyGoalMinutes,maxDailyGoalMinutes);

@override
String toString() {
  return 'Options(explanationLanguages: $explanationLanguages, interfaceLanguages: $interfaceLanguages, targetLanguages: $targetLanguages, cefrLevels: $cefrLevels, interestSuggestions: $interestSuggestions, minDailyGoalMinutes: $minDailyGoalMinutes, maxDailyGoalMinutes: $maxDailyGoalMinutes)';
}


}

/// @nodoc
abstract mixin class $OptionsCopyWith<$Res>  {
  factory $OptionsCopyWith(Options value, $Res Function(Options) _then) = _$OptionsCopyWithImpl;
@useResult
$Res call({
 List<String>? explanationLanguages, List<String>? interfaceLanguages, List<String>? targetLanguages, List<OptionsCefrLevels>? cefrLevels, List<String>? interestSuggestions, int? minDailyGoalMinutes, int? maxDailyGoalMinutes
});




}
/// @nodoc
class _$OptionsCopyWithImpl<$Res>
    implements $OptionsCopyWith<$Res> {
  _$OptionsCopyWithImpl(this._self, this._then);

  final Options _self;
  final $Res Function(Options) _then;

/// Create a copy of Options
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? explanationLanguages = freezed,Object? interfaceLanguages = freezed,Object? targetLanguages = freezed,Object? cefrLevels = freezed,Object? interestSuggestions = freezed,Object? minDailyGoalMinutes = freezed,Object? maxDailyGoalMinutes = freezed,}) {
  return _then(_self.copyWith(
explanationLanguages: freezed == explanationLanguages ? _self.explanationLanguages : explanationLanguages // ignore: cast_nullable_to_non_nullable
as List<String>?,interfaceLanguages: freezed == interfaceLanguages ? _self.interfaceLanguages : interfaceLanguages // ignore: cast_nullable_to_non_nullable
as List<String>?,targetLanguages: freezed == targetLanguages ? _self.targetLanguages : targetLanguages // ignore: cast_nullable_to_non_nullable
as List<String>?,cefrLevels: freezed == cefrLevels ? _self.cefrLevels : cefrLevels // ignore: cast_nullable_to_non_nullable
as List<OptionsCefrLevels>?,interestSuggestions: freezed == interestSuggestions ? _self.interestSuggestions : interestSuggestions // ignore: cast_nullable_to_non_nullable
as List<String>?,minDailyGoalMinutes: freezed == minDailyGoalMinutes ? _self.minDailyGoalMinutes : minDailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,maxDailyGoalMinutes: freezed == maxDailyGoalMinutes ? _self.maxDailyGoalMinutes : maxDailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Options].
extension OptionsPatterns on Options {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Options value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Options() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Options value)  $default,){
final _that = this;
switch (_that) {
case _Options():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Options value)?  $default,){
final _that = this;
switch (_that) {
case _Options() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String>? explanationLanguages,  List<String>? interfaceLanguages,  List<String>? targetLanguages,  List<OptionsCefrLevels>? cefrLevels,  List<String>? interestSuggestions,  int? minDailyGoalMinutes,  int? maxDailyGoalMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Options() when $default != null:
return $default(_that.explanationLanguages,_that.interfaceLanguages,_that.targetLanguages,_that.cefrLevels,_that.interestSuggestions,_that.minDailyGoalMinutes,_that.maxDailyGoalMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String>? explanationLanguages,  List<String>? interfaceLanguages,  List<String>? targetLanguages,  List<OptionsCefrLevels>? cefrLevels,  List<String>? interestSuggestions,  int? minDailyGoalMinutes,  int? maxDailyGoalMinutes)  $default,) {final _that = this;
switch (_that) {
case _Options():
return $default(_that.explanationLanguages,_that.interfaceLanguages,_that.targetLanguages,_that.cefrLevels,_that.interestSuggestions,_that.minDailyGoalMinutes,_that.maxDailyGoalMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String>? explanationLanguages,  List<String>? interfaceLanguages,  List<String>? targetLanguages,  List<OptionsCefrLevels>? cefrLevels,  List<String>? interestSuggestions,  int? minDailyGoalMinutes,  int? maxDailyGoalMinutes)?  $default,) {final _that = this;
switch (_that) {
case _Options() when $default != null:
return $default(_that.explanationLanguages,_that.interfaceLanguages,_that.targetLanguages,_that.cefrLevels,_that.interestSuggestions,_that.minDailyGoalMinutes,_that.maxDailyGoalMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Options implements Options {
  const _Options({final  List<String>? explanationLanguages, final  List<String>? interfaceLanguages, final  List<String>? targetLanguages, final  List<OptionsCefrLevels>? cefrLevels, final  List<String>? interestSuggestions, this.minDailyGoalMinutes, this.maxDailyGoalMinutes}): _explanationLanguages = explanationLanguages,_interfaceLanguages = interfaceLanguages,_targetLanguages = targetLanguages,_cefrLevels = cefrLevels,_interestSuggestions = interestSuggestions;
  factory _Options.fromJson(Map<String, dynamic> json) => _$OptionsFromJson(json);

 final  List<String>? _explanationLanguages;
@override List<String>? get explanationLanguages {
  final value = _explanationLanguages;
  if (value == null) return null;
  if (_explanationLanguages is EqualUnmodifiableListView) return _explanationLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _interfaceLanguages;
@override List<String>? get interfaceLanguages {
  final value = _interfaceLanguages;
  if (value == null) return null;
  if (_interfaceLanguages is EqualUnmodifiableListView) return _interfaceLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _targetLanguages;
@override List<String>? get targetLanguages {
  final value = _targetLanguages;
  if (value == null) return null;
  if (_targetLanguages is EqualUnmodifiableListView) return _targetLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<OptionsCefrLevels>? _cefrLevels;
@override List<OptionsCefrLevels>? get cefrLevels {
  final value = _cefrLevels;
  if (value == null) return null;
  if (_cefrLevels is EqualUnmodifiableListView) return _cefrLevels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _interestSuggestions;
@override List<String>? get interestSuggestions {
  final value = _interestSuggestions;
  if (value == null) return null;
  if (_interestSuggestions is EqualUnmodifiableListView) return _interestSuggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? minDailyGoalMinutes;
@override final  int? maxDailyGoalMinutes;

/// Create a copy of Options
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionsCopyWith<_Options> get copyWith => __$OptionsCopyWithImpl<_Options>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OptionsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Options&&const DeepCollectionEquality().equals(other._explanationLanguages, _explanationLanguages)&&const DeepCollectionEquality().equals(other._interfaceLanguages, _interfaceLanguages)&&const DeepCollectionEquality().equals(other._targetLanguages, _targetLanguages)&&const DeepCollectionEquality().equals(other._cefrLevels, _cefrLevels)&&const DeepCollectionEquality().equals(other._interestSuggestions, _interestSuggestions)&&(identical(other.minDailyGoalMinutes, minDailyGoalMinutes) || other.minDailyGoalMinutes == minDailyGoalMinutes)&&(identical(other.maxDailyGoalMinutes, maxDailyGoalMinutes) || other.maxDailyGoalMinutes == maxDailyGoalMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_explanationLanguages),const DeepCollectionEquality().hash(_interfaceLanguages),const DeepCollectionEquality().hash(_targetLanguages),const DeepCollectionEquality().hash(_cefrLevels),const DeepCollectionEquality().hash(_interestSuggestions),minDailyGoalMinutes,maxDailyGoalMinutes);

@override
String toString() {
  return 'Options(explanationLanguages: $explanationLanguages, interfaceLanguages: $interfaceLanguages, targetLanguages: $targetLanguages, cefrLevels: $cefrLevels, interestSuggestions: $interestSuggestions, minDailyGoalMinutes: $minDailyGoalMinutes, maxDailyGoalMinutes: $maxDailyGoalMinutes)';
}


}

/// @nodoc
abstract mixin class _$OptionsCopyWith<$Res> implements $OptionsCopyWith<$Res> {
  factory _$OptionsCopyWith(_Options value, $Res Function(_Options) _then) = __$OptionsCopyWithImpl;
@override @useResult
$Res call({
 List<String>? explanationLanguages, List<String>? interfaceLanguages, List<String>? targetLanguages, List<OptionsCefrLevels>? cefrLevels, List<String>? interestSuggestions, int? minDailyGoalMinutes, int? maxDailyGoalMinutes
});




}
/// @nodoc
class __$OptionsCopyWithImpl<$Res>
    implements _$OptionsCopyWith<$Res> {
  __$OptionsCopyWithImpl(this._self, this._then);

  final _Options _self;
  final $Res Function(_Options) _then;

/// Create a copy of Options
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? explanationLanguages = freezed,Object? interfaceLanguages = freezed,Object? targetLanguages = freezed,Object? cefrLevels = freezed,Object? interestSuggestions = freezed,Object? minDailyGoalMinutes = freezed,Object? maxDailyGoalMinutes = freezed,}) {
  return _then(_Options(
explanationLanguages: freezed == explanationLanguages ? _self._explanationLanguages : explanationLanguages // ignore: cast_nullable_to_non_nullable
as List<String>?,interfaceLanguages: freezed == interfaceLanguages ? _self._interfaceLanguages : interfaceLanguages // ignore: cast_nullable_to_non_nullable
as List<String>?,targetLanguages: freezed == targetLanguages ? _self._targetLanguages : targetLanguages // ignore: cast_nullable_to_non_nullable
as List<String>?,cefrLevels: freezed == cefrLevels ? _self._cefrLevels : cefrLevels // ignore: cast_nullable_to_non_nullable
as List<OptionsCefrLevels>?,interestSuggestions: freezed == interestSuggestions ? _self._interestSuggestions : interestSuggestions // ignore: cast_nullable_to_non_nullable
as List<String>?,minDailyGoalMinutes: freezed == minDailyGoalMinutes ? _self.minDailyGoalMinutes : minDailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,maxDailyGoalMinutes: freezed == maxDailyGoalMinutes ? _self.maxDailyGoalMinutes : maxDailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
