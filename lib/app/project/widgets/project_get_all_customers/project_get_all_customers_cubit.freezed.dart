// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_all_customers_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetAllCustomersState {

 GetAllCustomersResponse? get getAllCustomersResponse; BooleanStatus get getAllCustomersStatus;
/// Create a copy of ProjectGetAllCustomersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetAllCustomersStateCopyWith<ProjectGetAllCustomersState> get copyWith => _$ProjectGetAllCustomersStateCopyWithImpl<ProjectGetAllCustomersState>(this as ProjectGetAllCustomersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetAllCustomersState&&(identical(other.getAllCustomersResponse, getAllCustomersResponse) || other.getAllCustomersResponse == getAllCustomersResponse)&&(identical(other.getAllCustomersStatus, getAllCustomersStatus) || other.getAllCustomersStatus == getAllCustomersStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllCustomersResponse,getAllCustomersStatus);

@override
String toString() {
  return 'ProjectGetAllCustomersState(getAllCustomersResponse: $getAllCustomersResponse, getAllCustomersStatus: $getAllCustomersStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetAllCustomersStateCopyWith<$Res>  {
  factory $ProjectGetAllCustomersStateCopyWith(ProjectGetAllCustomersState value, $Res Function(ProjectGetAllCustomersState) _then) = _$ProjectGetAllCustomersStateCopyWithImpl;
@useResult
$Res call({
 GetAllCustomersResponse? getAllCustomersResponse, BooleanStatus getAllCustomersStatus
});




}
/// @nodoc
class _$ProjectGetAllCustomersStateCopyWithImpl<$Res>
    implements $ProjectGetAllCustomersStateCopyWith<$Res> {
  _$ProjectGetAllCustomersStateCopyWithImpl(this._self, this._then);

  final ProjectGetAllCustomersState _self;
  final $Res Function(ProjectGetAllCustomersState) _then;

/// Create a copy of ProjectGetAllCustomersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getAllCustomersResponse = freezed,Object? getAllCustomersStatus = null,}) {
  return _then(_self.copyWith(
getAllCustomersResponse: freezed == getAllCustomersResponse ? _self.getAllCustomersResponse : getAllCustomersResponse // ignore: cast_nullable_to_non_nullable
as GetAllCustomersResponse?,getAllCustomersStatus: null == getAllCustomersStatus ? _self.getAllCustomersStatus : getAllCustomersStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetAllCustomersState].
extension ProjectGetAllCustomersStatePatterns on ProjectGetAllCustomersState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetAllCustomersResponse? getAllCustomersResponse,  BooleanStatus getAllCustomersStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllCustomersResponse,_that.getAllCustomersStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetAllCustomersResponse? getAllCustomersResponse,  BooleanStatus getAllCustomersStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getAllCustomersResponse,_that.getAllCustomersStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetAllCustomersResponse? getAllCustomersResponse,  BooleanStatus getAllCustomersStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllCustomersResponse,_that.getAllCustomersStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetAllCustomersState {
  const _Initial({this.getAllCustomersResponse, this.getAllCustomersStatus = BooleanStatus.initial});
  

@override final  GetAllCustomersResponse? getAllCustomersResponse;
@override@JsonKey() final  BooleanStatus getAllCustomersStatus;

/// Create a copy of ProjectGetAllCustomersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getAllCustomersResponse, getAllCustomersResponse) || other.getAllCustomersResponse == getAllCustomersResponse)&&(identical(other.getAllCustomersStatus, getAllCustomersStatus) || other.getAllCustomersStatus == getAllCustomersStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllCustomersResponse,getAllCustomersStatus);

@override
String toString() {
  return 'ProjectGetAllCustomersState.initial(getAllCustomersResponse: $getAllCustomersResponse, getAllCustomersStatus: $getAllCustomersStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetAllCustomersStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetAllCustomersResponse? getAllCustomersResponse, BooleanStatus getAllCustomersStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetAllCustomersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getAllCustomersResponse = freezed,Object? getAllCustomersStatus = null,}) {
  return _then(_Initial(
getAllCustomersResponse: freezed == getAllCustomersResponse ? _self.getAllCustomersResponse : getAllCustomersResponse // ignore: cast_nullable_to_non_nullable
as GetAllCustomersResponse?,getAllCustomersStatus: null == getAllCustomersStatus ? _self.getAllCustomersStatus : getAllCustomersStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
