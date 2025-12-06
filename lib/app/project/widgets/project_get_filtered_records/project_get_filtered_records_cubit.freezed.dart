// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_filtered_records_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetFilteredRecordsState {

 GetFilteredRecordsResponse? get getFilteredRecordsResponse; BooleanStatus get getFilteredRecordsStatus;
/// Create a copy of ProjectGetFilteredRecordsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetFilteredRecordsStateCopyWith<ProjectGetFilteredRecordsState> get copyWith => _$ProjectGetFilteredRecordsStateCopyWithImpl<ProjectGetFilteredRecordsState>(this as ProjectGetFilteredRecordsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetFilteredRecordsState&&(identical(other.getFilteredRecordsResponse, getFilteredRecordsResponse) || other.getFilteredRecordsResponse == getFilteredRecordsResponse)&&(identical(other.getFilteredRecordsStatus, getFilteredRecordsStatus) || other.getFilteredRecordsStatus == getFilteredRecordsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getFilteredRecordsResponse,getFilteredRecordsStatus);

@override
String toString() {
  return 'ProjectGetFilteredRecordsState(getFilteredRecordsResponse: $getFilteredRecordsResponse, getFilteredRecordsStatus: $getFilteredRecordsStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetFilteredRecordsStateCopyWith<$Res>  {
  factory $ProjectGetFilteredRecordsStateCopyWith(ProjectGetFilteredRecordsState value, $Res Function(ProjectGetFilteredRecordsState) _then) = _$ProjectGetFilteredRecordsStateCopyWithImpl;
@useResult
$Res call({
 GetFilteredRecordsResponse? getFilteredRecordsResponse, BooleanStatus getFilteredRecordsStatus
});




}
/// @nodoc
class _$ProjectGetFilteredRecordsStateCopyWithImpl<$Res>
    implements $ProjectGetFilteredRecordsStateCopyWith<$Res> {
  _$ProjectGetFilteredRecordsStateCopyWithImpl(this._self, this._then);

  final ProjectGetFilteredRecordsState _self;
  final $Res Function(ProjectGetFilteredRecordsState) _then;

/// Create a copy of ProjectGetFilteredRecordsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getFilteredRecordsResponse = freezed,Object? getFilteredRecordsStatus = null,}) {
  return _then(_self.copyWith(
getFilteredRecordsResponse: freezed == getFilteredRecordsResponse ? _self.getFilteredRecordsResponse : getFilteredRecordsResponse // ignore: cast_nullable_to_non_nullable
as GetFilteredRecordsResponse?,getFilteredRecordsStatus: null == getFilteredRecordsStatus ? _self.getFilteredRecordsStatus : getFilteredRecordsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetFilteredRecordsState].
extension ProjectGetFilteredRecordsStatePatterns on ProjectGetFilteredRecordsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetFilteredRecordsResponse? getFilteredRecordsResponse,  BooleanStatus getFilteredRecordsStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getFilteredRecordsResponse,_that.getFilteredRecordsStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetFilteredRecordsResponse? getFilteredRecordsResponse,  BooleanStatus getFilteredRecordsStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getFilteredRecordsResponse,_that.getFilteredRecordsStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetFilteredRecordsResponse? getFilteredRecordsResponse,  BooleanStatus getFilteredRecordsStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getFilteredRecordsResponse,_that.getFilteredRecordsStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetFilteredRecordsState {
  const _Initial({this.getFilteredRecordsResponse, this.getFilteredRecordsStatus = BooleanStatus.initial});
  

@override final  GetFilteredRecordsResponse? getFilteredRecordsResponse;
@override@JsonKey() final  BooleanStatus getFilteredRecordsStatus;

/// Create a copy of ProjectGetFilteredRecordsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getFilteredRecordsResponse, getFilteredRecordsResponse) || other.getFilteredRecordsResponse == getFilteredRecordsResponse)&&(identical(other.getFilteredRecordsStatus, getFilteredRecordsStatus) || other.getFilteredRecordsStatus == getFilteredRecordsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getFilteredRecordsResponse,getFilteredRecordsStatus);

@override
String toString() {
  return 'ProjectGetFilteredRecordsState.initial(getFilteredRecordsResponse: $getFilteredRecordsResponse, getFilteredRecordsStatus: $getFilteredRecordsStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetFilteredRecordsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetFilteredRecordsResponse? getFilteredRecordsResponse, BooleanStatus getFilteredRecordsStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetFilteredRecordsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getFilteredRecordsResponse = freezed,Object? getFilteredRecordsStatus = null,}) {
  return _then(_Initial(
getFilteredRecordsResponse: freezed == getFilteredRecordsResponse ? _self.getFilteredRecordsResponse : getFilteredRecordsResponse // ignore: cast_nullable_to_non_nullable
as GetFilteredRecordsResponse?,getFilteredRecordsStatus: null == getFilteredRecordsStatus ? _self.getFilteredRecordsStatus : getFilteredRecordsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
