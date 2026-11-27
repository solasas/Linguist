// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConversationView {

 int? get id; int? get contentItemId; String? get articleTitle; String? get focusCategory; String? get targetLanguage; String? get cefrLevel; DateTime? get createdAt; List<MessageView>? get messages;
/// Create a copy of ConversationView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationViewCopyWith<ConversationView> get copyWith => _$ConversationViewCopyWithImpl<ConversationView>(this as ConversationView, _$identity);

  /// Serializes this ConversationView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationView&&(identical(other.id, id) || other.id == id)&&(identical(other.contentItemId, contentItemId) || other.contentItemId == contentItemId)&&(identical(other.articleTitle, articleTitle) || other.articleTitle == articleTitle)&&(identical(other.focusCategory, focusCategory) || other.focusCategory == focusCategory)&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.messages, messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,contentItemId,articleTitle,focusCategory,targetLanguage,cefrLevel,createdAt,const DeepCollectionEquality().hash(messages));

@override
String toString() {
  return 'ConversationView(id: $id, contentItemId: $contentItemId, articleTitle: $articleTitle, focusCategory: $focusCategory, targetLanguage: $targetLanguage, cefrLevel: $cefrLevel, createdAt: $createdAt, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $ConversationViewCopyWith<$Res>  {
  factory $ConversationViewCopyWith(ConversationView value, $Res Function(ConversationView) _then) = _$ConversationViewCopyWithImpl;
@useResult
$Res call({
 int? id, int? contentItemId, String? articleTitle, String? focusCategory, String? targetLanguage, String? cefrLevel, DateTime? createdAt, List<MessageView>? messages
});




}
/// @nodoc
class _$ConversationViewCopyWithImpl<$Res>
    implements $ConversationViewCopyWith<$Res> {
  _$ConversationViewCopyWithImpl(this._self, this._then);

  final ConversationView _self;
  final $Res Function(ConversationView) _then;

/// Create a copy of ConversationView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? contentItemId = freezed,Object? articleTitle = freezed,Object? focusCategory = freezed,Object? targetLanguage = freezed,Object? cefrLevel = freezed,Object? createdAt = freezed,Object? messages = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,contentItemId: freezed == contentItemId ? _self.contentItemId : contentItemId // ignore: cast_nullable_to_non_nullable
as int?,articleTitle: freezed == articleTitle ? _self.articleTitle : articleTitle // ignore: cast_nullable_to_non_nullable
as String?,focusCategory: freezed == focusCategory ? _self.focusCategory : focusCategory // ignore: cast_nullable_to_non_nullable
as String?,targetLanguage: freezed == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,messages: freezed == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageView>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversationView].
extension ConversationViewPatterns on ConversationView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationView value)  $default,){
final _that = this;
switch (_that) {
case _ConversationView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationView value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int? contentItemId,  String? articleTitle,  String? focusCategory,  String? targetLanguage,  String? cefrLevel,  DateTime? createdAt,  List<MessageView>? messages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationView() when $default != null:
return $default(_that.id,_that.contentItemId,_that.articleTitle,_that.focusCategory,_that.targetLanguage,_that.cefrLevel,_that.createdAt,_that.messages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int? contentItemId,  String? articleTitle,  String? focusCategory,  String? targetLanguage,  String? cefrLevel,  DateTime? createdAt,  List<MessageView>? messages)  $default,) {final _that = this;
switch (_that) {
case _ConversationView():
return $default(_that.id,_that.contentItemId,_that.articleTitle,_that.focusCategory,_that.targetLanguage,_that.cefrLevel,_that.createdAt,_that.messages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int? contentItemId,  String? articleTitle,  String? focusCategory,  String? targetLanguage,  String? cefrLevel,  DateTime? createdAt,  List<MessageView>? messages)?  $default,) {final _that = this;
switch (_that) {
case _ConversationView() when $default != null:
return $default(_that.id,_that.contentItemId,_that.articleTitle,_that.focusCategory,_that.targetLanguage,_that.cefrLevel,_that.createdAt,_that.messages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConversationView implements ConversationView {
  const _ConversationView({this.id, this.contentItemId, this.articleTitle, this.focusCategory, this.targetLanguage, this.cefrLevel, this.createdAt, final  List<MessageView>? messages}): _messages = messages;
  factory _ConversationView.fromJson(Map<String, dynamic> json) => _$ConversationViewFromJson(json);

@override final  int? id;
@override final  int? contentItemId;
@override final  String? articleTitle;
@override final  String? focusCategory;
@override final  String? targetLanguage;
@override final  String? cefrLevel;
@override final  DateTime? createdAt;
 final  List<MessageView>? _messages;
@override List<MessageView>? get messages {
  final value = _messages;
  if (value == null) return null;
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ConversationView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationViewCopyWith<_ConversationView> get copyWith => __$ConversationViewCopyWithImpl<_ConversationView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversationViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationView&&(identical(other.id, id) || other.id == id)&&(identical(other.contentItemId, contentItemId) || other.contentItemId == contentItemId)&&(identical(other.articleTitle, articleTitle) || other.articleTitle == articleTitle)&&(identical(other.focusCategory, focusCategory) || other.focusCategory == focusCategory)&&(identical(other.targetLanguage, targetLanguage) || other.targetLanguage == targetLanguage)&&(identical(other.cefrLevel, cefrLevel) || other.cefrLevel == cefrLevel)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._messages, _messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,contentItemId,articleTitle,focusCategory,targetLanguage,cefrLevel,createdAt,const DeepCollectionEquality().hash(_messages));

@override
String toString() {
  return 'ConversationView(id: $id, contentItemId: $contentItemId, articleTitle: $articleTitle, focusCategory: $focusCategory, targetLanguage: $targetLanguage, cefrLevel: $cefrLevel, createdAt: $createdAt, messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$ConversationViewCopyWith<$Res> implements $ConversationViewCopyWith<$Res> {
  factory _$ConversationViewCopyWith(_ConversationView value, $Res Function(_ConversationView) _then) = __$ConversationViewCopyWithImpl;
@override @useResult
$Res call({
 int? id, int? contentItemId, String? articleTitle, String? focusCategory, String? targetLanguage, String? cefrLevel, DateTime? createdAt, List<MessageView>? messages
});




}
/// @nodoc
class __$ConversationViewCopyWithImpl<$Res>
    implements _$ConversationViewCopyWith<$Res> {
  __$ConversationViewCopyWithImpl(this._self, this._then);

  final _ConversationView _self;
  final $Res Function(_ConversationView) _then;

/// Create a copy of ConversationView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? contentItemId = freezed,Object? articleTitle = freezed,Object? focusCategory = freezed,Object? targetLanguage = freezed,Object? cefrLevel = freezed,Object? createdAt = freezed,Object? messages = freezed,}) {
  return _then(_ConversationView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,contentItemId: freezed == contentItemId ? _self.contentItemId : contentItemId // ignore: cast_nullable_to_non_nullable
as int?,articleTitle: freezed == articleTitle ? _self.articleTitle : articleTitle // ignore: cast_nullable_to_non_nullable
as String?,focusCategory: freezed == focusCategory ? _self.focusCategory : focusCategory // ignore: cast_nullable_to_non_nullable
as String?,targetLanguage: freezed == targetLanguage ? _self.targetLanguage : targetLanguage // ignore: cast_nullable_to_non_nullable
as String?,cefrLevel: freezed == cefrLevel ? _self.cefrLevel : cefrLevel // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,messages: freezed == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageView>?,
  ));
}


}

// dart format on
