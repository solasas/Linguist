// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressView {

 String? get language; String? get cefrLevel; String? get cefrLevelSource; int? get streakDays; bool? get activeToday; int? get todayMinutes; int? get dailyGoalMinutes; int? get wordsSaved; int? get wordsMastered; int? get wordsDue; int? get lessonsCompleted; double? get averageLessonScore; List<WeakArea>? get weakAreas; List<DayCount>? get articlesPerDay; List<DayMinutes>? get week;
/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<ProgressView> get copyWith => _$ProgressViewCopyWithImpl<ProgressView>(this as ProgressView, _$identity);

  /// Serializes this ProgressView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressView&&(identical(other.language, language) || other.language == language)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.cefrLevelSource, cefrLevelSource) || other.cefrLevelSource == cefrLevelSource)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.activeToday, activeToday) || other.activeToday == activeToday)&&(identical(other.todayMinutes, todayMinutes) || other.todayMinutes == todayMinutes)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.wordsSaved, wordsSaved) || other.wordsSaved == wordsSaved)&&(identical(other.wordsMastered, wordsMastered) || other.wordsMastered == wordsMastered)&&(identical(other.wordsDue, wordsDue) || other.wordsDue == wordsDue)&&(identical(other.lessonsCompleted, lessonsCompleted) || other.lessonsCompleted == lessonsCompleted)&&(identical(other.averageLessonScore, averageLessonScore) || other.averageLessonScore == averageLessonScore)&&const DeepCollectionEquality().equals(other.weakAreas, weakAreas)&&const DeepCollectionEquality().equals(other.articlesPerDay, articlesPerDay)&&const DeepCollectionEquality().equals(other.week, week));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,language,cefrLevel,cefrLevelSource,streakDays,activeToday,todayMinutes,dailyGoalMinutes,wordsSaved,wordsMastered,wordsDue,lessonsCompleted,averageLessonScore,const DeepCollectionEquality().hash(weakAreas),const DeepCollectionEquality().hash(articlesPerDay),const DeepCollectionEquality().hash(week));

@override
String toString() {
  return 'ProgressView(language: $language, cefrLevel: $cefrLevel, cefrLevelSource: $cefrLevelSource, streakDays: $streakDays, activeToday: $activeToday, todayMinutes: $todayMinutes, dailyGoalMinutes: $dailyGoalMinutes, wordsSaved: $wordsSaved, wordsMastered: $wordsMastered, wordsDue: $wordsDue, lessonsCompleted: $lessonsCompleted, averageLessonScore: $averageLessonScore, weakAreas: $weakAreas, articlesPerDay: $articlesPerDay, week: $week)';
}


}

/// @nodoc
abstract mixin class $ProgressViewCopyWith<$Res>  {
  factory $ProgressViewCopyWith(ProgressView value, $Res Function(ProgressView) _then) = _$ProgressViewCopyWithImpl;
@useResult
$Res call({
 String? language, String? cefrLevel, String? cefrLevelSource, int? streakDays, bool? activeToday, int? todayMinutes, int? dailyGoalMinutes, int? wordsSaved, int? wordsMastered, int? wordsDue, int? lessonsCompleted, double? averageLessonScore, List<WeakArea>? weakAreas, List<DayCount>? articlesPerDay, List<DayMinutes>? week
});




}
/// @nodoc
class _$ProgressViewCopyWithImpl<$Res>
    implements $ProgressViewCopyWith<$Res> {
  _$ProgressViewCopyWithImpl(this._self, this._then);

  final ProgressView _self;
  final $Res Function(ProgressView) _then;

/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? language = freezed,Object? cefrLevel = freezed,Object? cefrLevelSource = freezed,Object? streakDays = freezed,Object? activeToday = freezed,Object? todayMinutes = freezed,Object? dailyGoalMinutes = freezed,Object? wordsSaved = freezed,Object? wordsMastered = freezed,Object? wordsDue = freezed,Object? lessonsCompleted = freezed,Object? averageLessonScore = freezed,Object? weakAreas = freezed,Object? articlesPerDay = freezed,Object? week = freezed,}) {
  return _then(_self.copyWith(
language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String?,cefrLevelSource: freezed == cefrLevelSource ? _self.cefrLevelSource : cefrLevelSource // ignore: cast_nullable_to_non_nullable
as String?,streakDays: freezed == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int?,activeToday: freezed == activeToday ? _self.activeToday : activeToday // ignore: cast_nullable_to_non_nullable
as bool?,todayMinutes: freezed == todayMinutes ? _self.todayMinutes : todayMinutes // ignore: cast_nullable_to_non_nullable
as int?,dailyGoalMinutes: freezed == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,wordsSaved: freezed == wordsSaved ? _self.wordsSaved : wordsSaved // ignore: cast_nullable_to_non_nullable
as int?,wordsMastered: freezed == wordsMastered ? _self.wordsMastered : wordsMastered // ignore: cast_nullable_to_non_nullable
as int?,wordsDue: freezed == wordsDue ? _self.wordsDue : wordsDue // ignore: cast_nullable_to_non_nullable
as int?,lessonsCompleted: freezed == lessonsCompleted ? _self.lessonsCompleted : lessonsCompleted // ignore: cast_nullable_to_non_nullable
as int?,averageLessonScore: freezed == averageLessonScore ? _self.averageLessonScore : averageLessonScore // ignore: cast_nullable_to_non_nullable
as double?,weakAreas: freezed == weakAreas ? _self.weakAreas : weakAreas // ignore: cast_nullable_to_non_nullable
as List<WeakArea>?,articlesPerDay: freezed == articlesPerDay ? _self.articlesPerDay : articlesPerDay // ignore: cast_nullable_to_non_nullable
as List<DayCount>?,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as List<DayMinutes>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressView].
extension ProgressViewPatterns on ProgressView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressView value)  $default,){
final _that = this;
switch (_that) {
case _ProgressView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressView value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? language,  String? cefrLevel,  String? cefrLevelSource,  int? streakDays,  bool? activeToday,  int? todayMinutes,  int? dailyGoalMinutes,  int? wordsSaved,  int? wordsMastered,  int? wordsDue,  int? lessonsCompleted,  double? averageLessonScore,  List<WeakArea>? weakAreas,  List<DayCount>? articlesPerDay,  List<DayMinutes>? week)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
return $default(_that.language,_that.cefrLevel,_that.cefrLevelSource,_that.streakDays,_that.activeToday,_that.todayMinutes,_that.dailyGoalMinutes,_that.wordsSaved,_that.wordsMastered,_that.wordsDue,_that.lessonsCompleted,_that.averageLessonScore,_that.weakAreas,_that.articlesPerDay,_that.week);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? language,  String? cefrLevel,  String? cefrLevelSource,  int? streakDays,  bool? activeToday,  int? todayMinutes,  int? dailyGoalMinutes,  int? wordsSaved,  int? wordsMastered,  int? wordsDue,  int? lessonsCompleted,  double? averageLessonScore,  List<WeakArea>? weakAreas,  List<DayCount>? articlesPerDay,  List<DayMinutes>? week)  $default,) {final _that = this;
switch (_that) {
case _ProgressView():
return $default(_that.language,_that.cefrLevel,_that.cefrLevelSource,_that.streakDays,_that.activeToday,_that.todayMinutes,_that.dailyGoalMinutes,_that.wordsSaved,_that.wordsMastered,_that.wordsDue,_that.lessonsCompleted,_that.averageLessonScore,_that.weakAreas,_that.articlesPerDay,_that.week);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? language,  String? cefrLevel,  String? cefrLevelSource,  int? streakDays,  bool? activeToday,  int? todayMinutes,  int? dailyGoalMinutes,  int? wordsSaved,  int? wordsMastered,  int? wordsDue,  int? lessonsCompleted,  double? averageLessonScore,  List<WeakArea>? weakAreas,  List<DayCount>? articlesPerDay,  List<DayMinutes>? week)?  $default,) {final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
return $default(_that.language,_that.cefrLevel,_that.cefrLevelSource,_that.streakDays,_that.activeToday,_that.todayMinutes,_that.dailyGoalMinutes,_that.wordsSaved,_that.wordsMastered,_that.wordsDue,_that.lessonsCompleted,_that.averageLessonScore,_that.weakAreas,_that.articlesPerDay,_that.week);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressView implements ProgressView {
  const _ProgressView({this.language, this.cefrLevel, this.cefrLevelSource, this.streakDays, this.activeToday, this.todayMinutes, this.dailyGoalMinutes, this.wordsSaved, this.wordsMastered, this.wordsDue, this.lessonsCompleted, this.averageLessonScore, final  List<WeakArea>? weakAreas, final  List<DayCount>? articlesPerDay, final  List<DayMinutes>? week}): _weakAreas = weakAreas,_articlesPerDay = articlesPerDay,_week = week;
  factory _ProgressView.fromJson(Map<String, dynamic> json) => _$ProgressViewFromJson(json);

@override final  String? language;
@override final  String? cefrLevel;
@override final  String? cefrLevelSource;
@override final  int? streakDays;
@override final  bool? activeToday;
@override final  int? todayMinutes;
@override final  int? dailyGoalMinutes;
@override final  int? wordsSaved;
@override final  int? wordsMastered;
@override final  int? wordsDue;
@override final  int? lessonsCompleted;
@override final  double? averageLessonScore;
 final  List<WeakArea>? _weakAreas;
@override List<WeakArea>? get weakAreas {
  final value = _weakAreas;
  if (value == null) return null;
  if (_weakAreas is EqualUnmodifiableListView) return _weakAreas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DayCount>? _articlesPerDay;
@override List<DayCount>? get articlesPerDay {
  final value = _articlesPerDay;
  if (value == null) return null;
  if (_articlesPerDay is EqualUnmodifiableListView) return _articlesPerDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DayMinutes>? _week;
@override List<DayMinutes>? get week {
  final value = _week;
  if (value == null) return null;
  if (_week is EqualUnmodifiableListView) return _week;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressViewCopyWith<_ProgressView> get copyWith => __$ProgressViewCopyWithImpl<_ProgressView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressView&&(identical(other.language, language) || other.language == language)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.cefrLevelSource, cefrLevelSource) || other.cefrLevelSource == cefrLevelSource)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.activeToday, activeToday) || other.activeToday == activeToday)&&(identical(other.todayMinutes, todayMinutes) || other.todayMinutes == todayMinutes)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.wordsSaved, wordsSaved) || other.wordsSaved == wordsSaved)&&(identical(other.wordsMastered, wordsMastered) || other.wordsMastered == wordsMastered)&&(identical(other.wordsDue, wordsDue) || other.wordsDue == wordsDue)&&(identical(other.lessonsCompleted, lessonsCompleted) || other.lessonsCompleted == lessonsCompleted)&&(identical(other.averageLessonScore, averageLessonScore) || other.averageLessonScore == averageLessonScore)&&const DeepCollectionEquality().equals(other._weakAreas, _weakAreas)&&const DeepCollectionEquality().equals(other._articlesPerDay, _articlesPerDay)&&const DeepCollectionEquality().equals(other._week, _week));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,language,cefrLevel,cefrLevelSource,streakDays,activeToday,todayMinutes,dailyGoalMinutes,wordsSaved,wordsMastered,wordsDue,lessonsCompleted,averageLessonScore,const DeepCollectionEquality().hash(_weakAreas),const DeepCollectionEquality().hash(_articlesPerDay),const DeepCollectionEquality().hash(_week));

@override
String toString() {
  return 'ProgressView(language: $language, cefrLevel: $cefrLevel, cefrLevelSource: $cefrLevelSource, streakDays: $streakDays, activeToday: $activeToday, todayMinutes: $todayMinutes, dailyGoalMinutes: $dailyGoalMinutes, wordsSaved: $wordsSaved, wordsMastered: $wordsMastered, wordsDue: $wordsDue, lessonsCompleted: $lessonsCompleted, averageLessonScore: $averageLessonScore, weakAreas: $weakAreas, articlesPerDay: $articlesPerDay, week: $week)';
}


}

/// @nodoc
abstract mixin class _$ProgressViewCopyWith<$Res> implements $ProgressViewCopyWith<$Res> {
  factory _$ProgressViewCopyWith(_ProgressView value, $Res Function(_ProgressView) _then) = __$ProgressViewCopyWithImpl;
@override @useResult
$Res call({
 String? language, String? cefrLevel, String? cefrLevelSource, int? streakDays, bool? activeToday, int? todayMinutes, int? dailyGoalMinutes, int? wordsSaved, int? wordsMastered, int? wordsDue, int? lessonsCompleted, double? averageLessonScore, List<WeakArea>? weakAreas, List<DayCount>? articlesPerDay, List<DayMinutes>? week
});




}
/// @nodoc
class __$ProgressViewCopyWithImpl<$Res>
    implements _$ProgressViewCopyWith<$Res> {
  __$ProgressViewCopyWithImpl(this._self, this._then);

  final _ProgressView _self;
  final $Res Function(_ProgressView) _then;

/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? language = freezed,Object? cefrLevel = freezed,Object? cefrLevelSource = freezed,Object? streakDays = freezed,Object? activeToday = freezed,Object? todayMinutes = freezed,Object? dailyGoalMinutes = freezed,Object? wordsSaved = freezed,Object? wordsMastered = freezed,Object? wordsDue = freezed,Object? lessonsCompleted = freezed,Object? averageLessonScore = freezed,Object? weakAreas = freezed,Object? articlesPerDay = freezed,Object? week = freezed,}) {
  return _then(_ProgressView(
language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String?,cefrLevelSource: freezed == cefrLevelSource ? _self.cefrLevelSource : cefrLevelSource // ignore: cast_nullable_to_non_nullable
as String?,streakDays: freezed == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int?,activeToday: freezed == activeToday ? _self.activeToday : activeToday // ignore: cast_nullable_to_non_nullable
as bool?,todayMinutes: freezed == todayMinutes ? _self.todayMinutes : todayMinutes // ignore: cast_nullable_to_non_nullable
as int?,dailyGoalMinutes: freezed == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int?,wordsSaved: freezed == wordsSaved ? _self.wordsSaved : wordsSaved // ignore: cast_nullable_to_non_nullable
as int?,wordsMastered: freezed == wordsMastered ? _self.wordsMastered : wordsMastered // ignore: cast_nullable_to_non_nullable
as int?,wordsDue: freezed == wordsDue ? _self.wordsDue : wordsDue // ignore: cast_nullable_to_non_nullable
as int?,lessonsCompleted: freezed == lessonsCompleted ? _self.lessonsCompleted : lessonsCompleted // ignore: cast_nullable_to_non_nullable
as int?,averageLessonScore: freezed == averageLessonScore ? _self.averageLessonScore : averageLessonScore // ignore: cast_nullable_to_non_nullable
as double?,weakAreas: freezed == weakAreas ? _self._weakAreas : weakAreas // ignore: cast_nullable_to_non_nullable
as List<WeakArea>?,articlesPerDay: freezed == articlesPerDay ? _self._articlesPerDay : articlesPerDay // ignore: cast_nullable_to_non_nullable
as List<DayCount>?,week: freezed == week ? _self._week : week // ignore: cast_nullable_to_non_nullable
as List<DayMinutes>?,
  ));
}


}

// dart format on
