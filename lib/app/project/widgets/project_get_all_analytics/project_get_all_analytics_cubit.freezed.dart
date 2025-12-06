// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_all_analytics_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetAllAnalyticsState {

 GetAllAnalyticsResponse? get getAllAnalyticsResponse; BooleanStatus get getAllAnalyticsStatus;
/// Create a copy of ProjectGetAllAnalyticsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetAllAnalyticsStateCopyWith<ProjectGetAllAnalyticsState> get copyWith => _$ProjectGetAllAnalyticsStateCopyWithImpl<ProjectGetAllAnalyticsState>(this as ProjectGetAllAnalyticsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetAllAnalyticsState&&(identical(other.getAllAnalyticsResponse, getAllAnalyticsResponse) || other.getAllAnalyticsResponse == getAllAnalyticsResponse)&&(identical(other.getAllAnalyticsStatus, getAllAnalyticsStatus) || other.getAllAnalyticsStatus == getAllAnalyticsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllAnalyticsResponse,getAllAnalyticsStatus);

@override
String toString() {
  return 'ProjectGetAllAnalyticsState(getAllAnalyticsResponse: $getAllAnalyticsResponse, getAllAnalyticsStatus: $getAllAnalyticsStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetAllAnalyticsStateCopyWith<$Res>  {
  factory $ProjectGetAllAnalyticsStateCopyWith(ProjectGetAllAnalyticsState value, $Res Function(ProjectGetAllAnalyticsState) _then) = _$ProjectGetAllAnalyticsStateCopyWithImpl;
@useResult
$Res call({
 GetAllAnalyticsResponse? getAllAnalyticsResponse, BooleanStatus getAllAnalyticsStatus
});




}
/// @nodoc
class _$ProjectGetAllAnalyticsStateCopyWithImpl<$Res>
    implements $ProjectGetAllAnalyticsStateCopyWith<$Res> {
  _$ProjectGetAllAnalyticsStateCopyWithImpl(this._self, this._then);

  final ProjectGetAllAnalyticsState _self;
  final $Res Function(ProjectGetAllAnalyticsState) _then;

/// Create a copy of ProjectGetAllAnalyticsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getAllAnalyticsResponse = freezed,Object? getAllAnalyticsStatus = null,}) {
  return _then(_self.copyWith(
getAllAnalyticsResponse: freezed == getAllAnalyticsResponse ? _self.getAllAnalyticsResponse : getAllAnalyticsResponse // ignore: cast_nullable_to_non_nullable
as GetAllAnalyticsResponse?,getAllAnalyticsStatus: null == getAllAnalyticsStatus ? _self.getAllAnalyticsStatus : getAllAnalyticsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetAllAnalyticsState].
extension ProjectGetAllAnalyticsStatePatterns on ProjectGetAllAnalyticsState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetAllAnalyticsResponse? getAllAnalyticsResponse,  BooleanStatus getAllAnalyticsStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllAnalyticsResponse,_that.getAllAnalyticsStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetAllAnalyticsResponse? getAllAnalyticsResponse,  BooleanStatus getAllAnalyticsStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getAllAnalyticsResponse,_that.getAllAnalyticsStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetAllAnalyticsResponse? getAllAnalyticsResponse,  BooleanStatus getAllAnalyticsStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllAnalyticsResponse,_that.getAllAnalyticsStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetAllAnalyticsState {
  const _Initial({this.getAllAnalyticsResponse, this.getAllAnalyticsStatus = BooleanStatus.initial});
  

@override final  GetAllAnalyticsResponse? getAllAnalyticsResponse;
@override@JsonKey() final  BooleanStatus getAllAnalyticsStatus;

/// Create a copy of ProjectGetAllAnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getAllAnalyticsResponse, getAllAnalyticsResponse) || other.getAllAnalyticsResponse == getAllAnalyticsResponse)&&(identical(other.getAllAnalyticsStatus, getAllAnalyticsStatus) || other.getAllAnalyticsStatus == getAllAnalyticsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllAnalyticsResponse,getAllAnalyticsStatus);

@override
String toString() {
  return 'ProjectGetAllAnalyticsState.initial(getAllAnalyticsResponse: $getAllAnalyticsResponse, getAllAnalyticsStatus: $getAllAnalyticsStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetAllAnalyticsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetAllAnalyticsResponse? getAllAnalyticsResponse, BooleanStatus getAllAnalyticsStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetAllAnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getAllAnalyticsResponse = freezed,Object? getAllAnalyticsStatus = null,}) {
  return _then(_Initial(
getAllAnalyticsResponse: freezed == getAllAnalyticsResponse ? _self.getAllAnalyticsResponse : getAllAnalyticsResponse // ignore: cast_nullable_to_non_nullable
as GetAllAnalyticsResponse?,getAllAnalyticsStatus: null == getAllAnalyticsStatus ? _self.getAllAnalyticsStatus : getAllAnalyticsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
