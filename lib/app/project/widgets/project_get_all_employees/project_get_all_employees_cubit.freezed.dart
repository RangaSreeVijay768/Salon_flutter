// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_all_employees_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetAllEmployeesState {

 GetAllEmployeesResponse? get getAllEmployeesResponse; BooleanStatus get getAllEmployeesStatus;
/// Create a copy of ProjectGetAllEmployeesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetAllEmployeesStateCopyWith<ProjectGetAllEmployeesState> get copyWith => _$ProjectGetAllEmployeesStateCopyWithImpl<ProjectGetAllEmployeesState>(this as ProjectGetAllEmployeesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetAllEmployeesState&&(identical(other.getAllEmployeesResponse, getAllEmployeesResponse) || other.getAllEmployeesResponse == getAllEmployeesResponse)&&(identical(other.getAllEmployeesStatus, getAllEmployeesStatus) || other.getAllEmployeesStatus == getAllEmployeesStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllEmployeesResponse,getAllEmployeesStatus);

@override
String toString() {
  return 'ProjectGetAllEmployeesState(getAllEmployeesResponse: $getAllEmployeesResponse, getAllEmployeesStatus: $getAllEmployeesStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetAllEmployeesStateCopyWith<$Res>  {
  factory $ProjectGetAllEmployeesStateCopyWith(ProjectGetAllEmployeesState value, $Res Function(ProjectGetAllEmployeesState) _then) = _$ProjectGetAllEmployeesStateCopyWithImpl;
@useResult
$Res call({
 GetAllEmployeesResponse? getAllEmployeesResponse, BooleanStatus getAllEmployeesStatus
});




}
/// @nodoc
class _$ProjectGetAllEmployeesStateCopyWithImpl<$Res>
    implements $ProjectGetAllEmployeesStateCopyWith<$Res> {
  _$ProjectGetAllEmployeesStateCopyWithImpl(this._self, this._then);

  final ProjectGetAllEmployeesState _self;
  final $Res Function(ProjectGetAllEmployeesState) _then;

/// Create a copy of ProjectGetAllEmployeesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getAllEmployeesResponse = freezed,Object? getAllEmployeesStatus = null,}) {
  return _then(_self.copyWith(
getAllEmployeesResponse: freezed == getAllEmployeesResponse ? _self.getAllEmployeesResponse : getAllEmployeesResponse // ignore: cast_nullable_to_non_nullable
as GetAllEmployeesResponse?,getAllEmployeesStatus: null == getAllEmployeesStatus ? _self.getAllEmployeesStatus : getAllEmployeesStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetAllEmployeesState].
extension ProjectGetAllEmployeesStatePatterns on ProjectGetAllEmployeesState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetAllEmployeesResponse? getAllEmployeesResponse,  BooleanStatus getAllEmployeesStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllEmployeesResponse,_that.getAllEmployeesStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetAllEmployeesResponse? getAllEmployeesResponse,  BooleanStatus getAllEmployeesStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getAllEmployeesResponse,_that.getAllEmployeesStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetAllEmployeesResponse? getAllEmployeesResponse,  BooleanStatus getAllEmployeesStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllEmployeesResponse,_that.getAllEmployeesStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetAllEmployeesState {
  const _Initial({this.getAllEmployeesResponse, this.getAllEmployeesStatus = BooleanStatus.initial});
  

@override final  GetAllEmployeesResponse? getAllEmployeesResponse;
@override@JsonKey() final  BooleanStatus getAllEmployeesStatus;

/// Create a copy of ProjectGetAllEmployeesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getAllEmployeesResponse, getAllEmployeesResponse) || other.getAllEmployeesResponse == getAllEmployeesResponse)&&(identical(other.getAllEmployeesStatus, getAllEmployeesStatus) || other.getAllEmployeesStatus == getAllEmployeesStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllEmployeesResponse,getAllEmployeesStatus);

@override
String toString() {
  return 'ProjectGetAllEmployeesState.initial(getAllEmployeesResponse: $getAllEmployeesResponse, getAllEmployeesStatus: $getAllEmployeesStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetAllEmployeesStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetAllEmployeesResponse? getAllEmployeesResponse, BooleanStatus getAllEmployeesStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetAllEmployeesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getAllEmployeesResponse = freezed,Object? getAllEmployeesStatus = null,}) {
  return _then(_Initial(
getAllEmployeesResponse: freezed == getAllEmployeesResponse ? _self.getAllEmployeesResponse : getAllEmployeesResponse // ignore: cast_nullable_to_non_nullable
as GetAllEmployeesResponse?,getAllEmployeesStatus: null == getAllEmployeesStatus ? _self.getAllEmployeesStatus : getAllEmployeesStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
