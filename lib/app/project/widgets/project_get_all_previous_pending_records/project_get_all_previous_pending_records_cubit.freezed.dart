// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_all_previous_pending_records_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetAllPreviousPendingRecordsState {

 GetAllPreviousPendingRecordsResponse? get getAllPreviousPendingRecordsResponse; BooleanStatus get getAllPreviousPendingRecordsStatus;
/// Create a copy of ProjectGetAllPreviousPendingRecordsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetAllPreviousPendingRecordsStateCopyWith<ProjectGetAllPreviousPendingRecordsState> get copyWith => _$ProjectGetAllPreviousPendingRecordsStateCopyWithImpl<ProjectGetAllPreviousPendingRecordsState>(this as ProjectGetAllPreviousPendingRecordsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetAllPreviousPendingRecordsState&&(identical(other.getAllPreviousPendingRecordsResponse, getAllPreviousPendingRecordsResponse) || other.getAllPreviousPendingRecordsResponse == getAllPreviousPendingRecordsResponse)&&(identical(other.getAllPreviousPendingRecordsStatus, getAllPreviousPendingRecordsStatus) || other.getAllPreviousPendingRecordsStatus == getAllPreviousPendingRecordsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllPreviousPendingRecordsResponse,getAllPreviousPendingRecordsStatus);

@override
String toString() {
  return 'ProjectGetAllPreviousPendingRecordsState(getAllPreviousPendingRecordsResponse: $getAllPreviousPendingRecordsResponse, getAllPreviousPendingRecordsStatus: $getAllPreviousPendingRecordsStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetAllPreviousPendingRecordsStateCopyWith<$Res>  {
  factory $ProjectGetAllPreviousPendingRecordsStateCopyWith(ProjectGetAllPreviousPendingRecordsState value, $Res Function(ProjectGetAllPreviousPendingRecordsState) _then) = _$ProjectGetAllPreviousPendingRecordsStateCopyWithImpl;
@useResult
$Res call({
 GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse, BooleanStatus getAllPreviousPendingRecordsStatus
});




}
/// @nodoc
class _$ProjectGetAllPreviousPendingRecordsStateCopyWithImpl<$Res>
    implements $ProjectGetAllPreviousPendingRecordsStateCopyWith<$Res> {
  _$ProjectGetAllPreviousPendingRecordsStateCopyWithImpl(this._self, this._then);

  final ProjectGetAllPreviousPendingRecordsState _self;
  final $Res Function(ProjectGetAllPreviousPendingRecordsState) _then;

/// Create a copy of ProjectGetAllPreviousPendingRecordsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getAllPreviousPendingRecordsResponse = freezed,Object? getAllPreviousPendingRecordsStatus = null,}) {
  return _then(_self.copyWith(
getAllPreviousPendingRecordsResponse: freezed == getAllPreviousPendingRecordsResponse ? _self.getAllPreviousPendingRecordsResponse : getAllPreviousPendingRecordsResponse // ignore: cast_nullable_to_non_nullable
as GetAllPreviousPendingRecordsResponse?,getAllPreviousPendingRecordsStatus: null == getAllPreviousPendingRecordsStatus ? _self.getAllPreviousPendingRecordsStatus : getAllPreviousPendingRecordsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetAllPreviousPendingRecordsState].
extension ProjectGetAllPreviousPendingRecordsStatePatterns on ProjectGetAllPreviousPendingRecordsState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse,  BooleanStatus getAllPreviousPendingRecordsStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllPreviousPendingRecordsResponse,_that.getAllPreviousPendingRecordsStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse,  BooleanStatus getAllPreviousPendingRecordsStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getAllPreviousPendingRecordsResponse,_that.getAllPreviousPendingRecordsStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse,  BooleanStatus getAllPreviousPendingRecordsStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllPreviousPendingRecordsResponse,_that.getAllPreviousPendingRecordsStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetAllPreviousPendingRecordsState {
  const _Initial({this.getAllPreviousPendingRecordsResponse, this.getAllPreviousPendingRecordsStatus = BooleanStatus.initial});
  

@override final  GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse;
@override@JsonKey() final  BooleanStatus getAllPreviousPendingRecordsStatus;

/// Create a copy of ProjectGetAllPreviousPendingRecordsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getAllPreviousPendingRecordsResponse, getAllPreviousPendingRecordsResponse) || other.getAllPreviousPendingRecordsResponse == getAllPreviousPendingRecordsResponse)&&(identical(other.getAllPreviousPendingRecordsStatus, getAllPreviousPendingRecordsStatus) || other.getAllPreviousPendingRecordsStatus == getAllPreviousPendingRecordsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllPreviousPendingRecordsResponse,getAllPreviousPendingRecordsStatus);

@override
String toString() {
  return 'ProjectGetAllPreviousPendingRecordsState.initial(getAllPreviousPendingRecordsResponse: $getAllPreviousPendingRecordsResponse, getAllPreviousPendingRecordsStatus: $getAllPreviousPendingRecordsStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetAllPreviousPendingRecordsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse, BooleanStatus getAllPreviousPendingRecordsStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetAllPreviousPendingRecordsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getAllPreviousPendingRecordsResponse = freezed,Object? getAllPreviousPendingRecordsStatus = null,}) {
  return _then(_Initial(
getAllPreviousPendingRecordsResponse: freezed == getAllPreviousPendingRecordsResponse ? _self.getAllPreviousPendingRecordsResponse : getAllPreviousPendingRecordsResponse // ignore: cast_nullable_to_non_nullable
as GetAllPreviousPendingRecordsResponse?,getAllPreviousPendingRecordsStatus: null == getAllPreviousPendingRecordsStatus ? _self.getAllPreviousPendingRecordsStatus : getAllPreviousPendingRecordsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
