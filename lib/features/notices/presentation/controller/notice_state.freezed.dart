// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeState {

 LoadStatus get status; NoticeFilter get filter; List<Notice> get notices; String? get openedId;
/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeStateCopyWith<NoticeState> get copyWith => _$NoticeStateCopyWithImpl<NoticeState>(this as NoticeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.openedId, _this.openedId) || other.openedId == _this.openedId));
}


@override
int get hashCode {
  final _this = this as NoticeState;
  return Object.hash(runtimeType,_this.status,_this.filter,const DeepCollectionEquality().hash(_this.notices),_this.openedId);
}

@override
String toString() {
  final _this = this as NoticeState;
  return 'NoticeState(status: ${_this.status}, filter: ${_this.filter}, notices: ${_this.notices}, openedId: ${_this.openedId})';
}


}

/// @nodoc
abstract mixin class $NoticeStateCopyWith<$Res>  {
  factory $NoticeStateCopyWith(NoticeState value, $Res Function(NoticeState) _then) = _$NoticeStateCopyWithImpl;
@useResult
$Res call({
 LoadStatus status, NoticeFilter filter, List<Notice> notices, String? openedId
});




}
/// @nodoc
class _$NoticeStateCopyWithImpl<$Res>
    implements $NoticeStateCopyWith<$Res> {
  _$NoticeStateCopyWithImpl(this._self, this._then);

  final NoticeState _self;
  final $Res Function(NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? filter = null,Object? notices = null,Object? openedId = freezed,}) {
  return _then(NoticeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,openedId: freezed == openedId ? _self.openedId : openedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeState].
extension NoticeStatePatterns on NoticeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadStatus status,  NoticeFilter filter,  List<Notice> notices,  String? openedId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.status,_that.filter,_that.notices,_that.openedId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadStatus status,  NoticeFilter filter,  List<Notice> notices,  String? openedId)  $default,) {final _that = this;
switch (_that) {
case _NoticeState():
return $default(_that.status,_that.filter,_that.notices,_that.openedId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadStatus status,  NoticeFilter filter,  List<Notice> notices,  String? openedId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.status,_that.filter,_that.notices,_that.openedId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeState extends NoticeState {
  const _NoticeState({this.status = LoadStatus.loading, this.filter = NoticeFilter.all,  List<Notice> notices = const [], this.openedId}): _notices = notices,super._();
  

@override@JsonKey() final  LoadStatus status;
@override@JsonKey() final  NoticeFilter filter;
 final  List<Notice> _notices;
@override@JsonKey() List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override final  String? openedId;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeStateCopyWith<_NoticeState> get copyWith => __$NoticeStateCopyWithImpl<_NoticeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeState&&(identical(other.status, status) || other.status == status)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.openedId, openedId) || other.openedId == openedId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,filter,const DeepCollectionEquality().hash(_notices),openedId);
}

@override
String toString() {
    return 'NoticeState(status: $status, filter: $filter, notices: $notices, openedId: $openedId)';
}


}

/// @nodoc
abstract mixin class _$NoticeStateCopyWith<$Res> implements $NoticeStateCopyWith<$Res> {
  factory _$NoticeStateCopyWith(_NoticeState value, $Res Function(_NoticeState) _then) = __$NoticeStateCopyWithImpl;
@override @useResult
$Res call({
 LoadStatus status, NoticeFilter filter, List<Notice> notices, String? openedId
});




}
/// @nodoc
class __$NoticeStateCopyWithImpl<$Res>
    implements _$NoticeStateCopyWith<$Res> {
  __$NoticeStateCopyWithImpl(this._self, this._then);

  final _NoticeState _self;
  final $Res Function(_NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? filter = null,Object? notices = null,Object? openedId = freezed,}) {
  return _then(_NoticeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,openedId: freezed == openedId ? _self.openedId : openedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
