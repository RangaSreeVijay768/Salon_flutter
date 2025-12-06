// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_all_records_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetAllRecordsState {

 GetAllRecordsResponse? get getAllRecordsResponse; BooleanStatus get getAllRecordsStatus;
/// Create a copy of ProjectGetAllRecordsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetAllRecordsStateCopyWith<ProjectGetAllRecordsState> get copyWith => _$ProjectGetAllRecordsStateCopyWithImpl<ProjectGetAllRecordsState>(this as ProjectGetAllRecordsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetAllRecordsState&&(identical(other.getAllRecordsResponse, getAllRecordsResponse) || other.getAllRecordsResponse == getAllRecordsResponse)&&(identical(other.getAllRecordsStatus, getAllRecordsStatus) || other.getAllRecordsStatus == getAllRecordsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllRecordsResponse,getAllRecordsStatus);

@override
String toString() {
  return 'ProjectGetAllRecordsState(getAllRecordsResponse: $getAllRecordsResponse, getAllRecordsStatus: $getAllRecordsStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetAllRecordsStateCopyWith<$Res>  {
  factory $ProjectGetAllRecordsStateCopyWith(ProjectGetAllRecordsState value, $Res Function(ProjectGetAllRecordsState) _then) = _$ProjectGetAllRecordsStateCopyWithImpl;
@useResult
$Res call({
 GetAllRecordsResponse? getAllRecordsResponse, BooleanStatus getAllRecordsStatus
});




}
/// @nodoc
class _$ProjectGetAllRecordsStateCopyWithImpl<$Res>
    implements $ProjectGetAllRecordsStateCopyWith<$Res> {
  _$ProjectGetAllRecordsStateCopyWithImpl(this._self, this._then);

  final ProjectGetAllRecordsState _self;
  final $Res Function(ProjectGetAllRecordsState) _then;

/// Create a copy of ProjectGetAllRecordsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getAllRecordsResponse = freezed,Object? getAllRecordsStatus = null,}) {
  return _then(_self.copyWith(
getAllRecordsResponse: freezed == getAllRecordsResponse ? _self.getAllRecordsResponse : getAllRecordsResponse // ignore: cast_nullable_to_non_nullable
as GetAllRecordsResponse?,getAllRecordsStatus: null == getAllRecordsStatus ? _self.getAllRecordsStatus : getAllRecordsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetAllRecordsState].
extension ProjectGetAllRecordsStatePatterns on ProjectGetAllRecordsState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetAllRecordsResponse? getAllRecordsResponse,  BooleanStatus getAllRecordsStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllRecordsResponse,_that.getAllRecordsStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetAllRecordsResponse? getAllRecordsResponse,  BooleanStatus getAllRecordsStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getAllRecordsResponse,_that.getAllRecordsStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetAllRecordsResponse? getAllRecordsResponse,  BooleanStatus getAllRecordsStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllRecordsResponse,_that.getAllRecordsStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetAllRecordsState {
  const _Initial({this.getAllRecordsResponse, this.getAllRecordsStatus = BooleanStatus.initial});
  

@override final  GetAllRecordsResponse? getAllRecordsResponse;
@override@JsonKey() final  BooleanStatus getAllRecordsStatus;

/// Create a copy of ProjectGetAllRecordsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getAllRecordsResponse, getAllRecordsResponse) || other.getAllRecordsResponse == getAllRecordsResponse)&&(identical(other.getAllRecordsStatus, getAllRecordsStatus) || other.getAllRecordsStatus == getAllRecordsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllRecordsResponse,getAllRecordsStatus);

@override
String toString() {
  return 'ProjectGetAllRecordsState.initial(getAllRecordsResponse: $getAllRecordsResponse, getAllRecordsStatus: $getAllRecordsStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetAllRecordsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetAllRecordsResponse? getAllRecordsResponse, BooleanStatus getAllRecordsStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetAllRecordsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getAllRecordsResponse = freezed,Object? getAllRecordsStatus = null,}) {
  return _then(_Initial(
getAllRecordsResponse: freezed == getAllRecordsResponse ? _self.getAllRecordsResponse : getAllRecordsResponse // ignore: cast_nullable_to_non_nullable
as GetAllRecordsResponse?,getAllRecordsStatus: null == getAllRecordsStatus ? _self.getAllRecordsStatus : getAllRecordsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
