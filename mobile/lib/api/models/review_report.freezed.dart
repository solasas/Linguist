// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewReport {

 int? get rows; int? get reviewed; int? get unreviewed; double? get errorRate; List<OperationStats>? get operations; List<NoteCount>? get commonNotes; List<String>? get invalidRows;
/// Create a copy of ReviewReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewReportCopyWith<ReviewReport> get copyWith => _$ReviewReportCopyWithImpl<ReviewReport>(this as ReviewReport, _$identity);

  /// Serializes this ReviewReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewReport&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.unreviewed, unreviewed) || other.unreviewed == unreviewed)&&(identical(other.errorRate, errorRate) || other.errorRate == errorRate)&&const DeepCollectionEquality().equals(other.operations, operations)&&const DeepCollectionEquality().equals(other.commonNotes, commonNotes)&&const DeepCollectionEquality().equals(other.invalidRows, invalidRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rows,reviewed,unreviewed,errorRate,const DeepCollectionEquality().hash(operations),const DeepCollectionEquality().hash(commonNotes),const DeepCollectionEquality().hash(invalidRows));

@override
String toString() {
  return 'ReviewReport(rows: $rows, reviewed: $reviewed, unreviewed: $unreviewed, errorRate: $errorRate, operations: $operations, commonNotes: $commonNotes, invalidRows: $invalidRows)';
}


}

/// @nodoc
abstract mixin class $ReviewReportCopyWith<$Res>  {
  factory $ReviewReportCopyWith(ReviewReport value, $Res Function(ReviewReport) _then) = _$ReviewReportCopyWithImpl;
@useResult
$Res call({
 int? rows, int? reviewed, int? unreviewed, double? errorRate, List<OperationStats>? operations, List<NoteCount>? commonNotes, List<String>? invalidRows
});




}
/// @nodoc
class _$ReviewReportCopyWithImpl<$Res>
    implements $ReviewReportCopyWith<$Res> {
  _$ReviewReportCopyWithImpl(this._self, this._then);

  final ReviewReport _self;
  final $Res Function(ReviewReport) _then;

/// Create a copy of ReviewReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? reviewed = freezed,Object? unreviewed = freezed,Object? errorRate = freezed,Object? operations = freezed,Object? commonNotes = freezed,Object? invalidRows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int?,reviewed: freezed == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int?,unreviewed: freezed == unreviewed ? _self.unreviewed : unreviewed // ignore: cast_nullable_to_non_nullable
as int?,errorRate: freezed == errorRate ? _self.errorRate : errorRate // ignore: cast_nullable_to_non_nullable
as double?,operations: freezed == operations ? _self.operations : operations // ignore: cast_nullable_to_non_nullable
as List<OperationStats>?,commonNotes: freezed == commonNotes ? _self.commonNotes : commonNotes // ignore: cast_nullable_to_non_nullable
as List<NoteCount>?,invalidRows: freezed == invalidRows ? _self.invalidRows : invalidRows // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewReport].
extension ReviewReportPatterns on ReviewReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewReport value)  $default,){
final _that = this;
switch (_that) {
case _ReviewReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewReport value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? rows,  int? reviewed,  int? unreviewed,  double? errorRate,  List<OperationStats>? operations,  List<NoteCount>? commonNotes,  List<String>? invalidRows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewReport() when $default != null:
return $default(_that.rows,_that.reviewed,_that.unreviewed,_that.errorRate,_that.operations,_that.commonNotes,_that.invalidRows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? rows,  int? reviewed,  int? unreviewed,  double? errorRate,  List<OperationStats>? operations,  List<NoteCount>? commonNotes,  List<String>? invalidRows)  $default,) {final _that = this;
switch (_that) {
case _ReviewReport():
return $default(_that.rows,_that.reviewed,_that.unreviewed,_that.errorRate,_that.operations,_that.commonNotes,_that.invalidRows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? rows,  int? reviewed,  int? unreviewed,  double? errorRate,  List<OperationStats>? operations,  List<NoteCount>? commonNotes,  List<String>? invalidRows)?  $default,) {final _that = this;
switch (_that) {
case _ReviewReport() when $default != null:
return $default(_that.rows,_that.reviewed,_that.unreviewed,_that.errorRate,_that.operations,_that.commonNotes,_that.invalidRows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewReport implements ReviewReport {
  const _ReviewReport({this.rows, this.reviewed, this.unreviewed, this.errorRate, final  List<OperationStats>? operations, final  List<NoteCount>? commonNotes, final  List<String>? invalidRows}): _operations = operations,_commonNotes = commonNotes,_invalidRows = invalidRows;
  factory _ReviewReport.fromJson(Map<String, dynamic> json) => _$ReviewReportFromJson(json);

@override final  int? rows;
@override final  int? reviewed;
@override final  int? unreviewed;
@override final  double? errorRate;
 final  List<OperationStats>? _operations;
@override List<OperationStats>? get operations {
  final value = _operations;
  if (value == null) return null;
  if (_operations is EqualUnmodifiableListView) return _operations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<NoteCount>? _commonNotes;
@override List<NoteCount>? get commonNotes {
  final value = _commonNotes;
  if (value == null) return null;
  if (_commonNotes is EqualUnmodifiableListView) return _commonNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _invalidRows;
@override List<String>? get invalidRows {
  final value = _invalidRows;
  if (value == null) return null;
  if (_invalidRows is EqualUnmodifiableListView) return _invalidRows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ReviewReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewReportCopyWith<_ReviewReport> get copyWith => __$ReviewReportCopyWithImpl<_ReviewReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewReportToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewReport&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.unreviewed, unreviewed) || other.unreviewed == unreviewed)&&(identical(other.errorRate, errorRate) || other.errorRate == errorRate)&&const DeepCollectionEquality().equals(other._operations, _operations)&&const DeepCollectionEquality().equals(other._commonNotes, _commonNotes)&&const DeepCollectionEquality().equals(other._invalidRows, _invalidRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rows,reviewed,unreviewed,errorRate,const DeepCollectionEquality().hash(_operations),const DeepCollectionEquality().hash(_commonNotes),const DeepCollectionEquality().hash(_invalidRows));

@override
String toString() {
  return 'ReviewReport(rows: $rows, reviewed: $reviewed, unreviewed: $unreviewed, errorRate: $errorRate, operations: $operations, commonNotes: $commonNotes, invalidRows: $invalidRows)';
}


}

/// @nodoc
abstract mixin class _$ReviewReportCopyWith<$Res> implements $ReviewReportCopyWith<$Res> {
  factory _$ReviewReportCopyWith(_ReviewReport value, $Res Function(_ReviewReport) _then) = __$ReviewReportCopyWithImpl;
@override @useResult
$Res call({
 int? rows, int? reviewed, int? unreviewed, double? errorRate, List<OperationStats>? operations, List<NoteCount>? commonNotes, List<String>? invalidRows
});




}
/// @nodoc
class __$ReviewReportCopyWithImpl<$Res>
    implements _$ReviewReportCopyWith<$Res> {
  __$ReviewReportCopyWithImpl(this._self, this._then);

  final _ReviewReport _self;
  final $Res Function(_ReviewReport) _then;

/// Create a copy of ReviewReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? reviewed = freezed,Object? unreviewed = freezed,Object? errorRate = freezed,Object? operations = freezed,Object? commonNotes = freezed,Object? invalidRows = freezed,}) {
  return _then(_ReviewReport(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int?,reviewed: freezed == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int?,unreviewed: freezed == unreviewed ? _self.unreviewed : unreviewed // ignore: cast_nullable_to_non_nullable
as int?,errorRate: freezed == errorRate ? _self.errorRate : errorRate // ignore: cast_nullable_to_non_nullable
as double?,operations: freezed == operations ? _self._operations : operations // ignore: cast_nullable_to_non_nullable
as List<OperationStats>?,commonNotes: freezed == commonNotes ? _self._commonNotes : commonNotes // ignore: cast_nullable_to_non_nullable
as List<NoteCount>?,invalidRows: freezed == invalidRows ? _self._invalidRows : invalidRows // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
