// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_records_by_date_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetRecordsByDateState {

 GetRecordsByDateResponse? get getRecordsByDateResponse; BooleanStatus get getRecordsByDateStatus;
/// Create a copy of ProjectGetRecordsByDateState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetRecordsByDateStateCopyWith<ProjectGetRecordsByDateState> get copyWith => _$ProjectGetRecordsByDateStateCopyWithImpl<ProjectGetRecordsByDateState>(this as ProjectGetRecordsByDateState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetRecordsByDateState&&(identical(other.getRecordsByDateResponse, getRecordsByDateResponse) || other.getRecordsByDateResponse == getRecordsByDateResponse)&&(identical(other.getRecordsByDateStatus, getRecordsByDateStatus) || other.getRecordsByDateStatus == getRecordsByDateStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getRecordsByDateResponse,getRecordsByDateStatus);

@override
String toString() {
  return 'ProjectGetRecordsByDateState(getRecordsByDateResponse: $getRecordsByDateResponse, getRecordsByDateStatus: $getRecordsByDateStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetRecordsByDateStateCopyWith<$Res>  {
  factory $ProjectGetRecordsByDateStateCopyWith(ProjectGetRecordsByDateState value, $Res Function(ProjectGetRecordsByDateState) _then) = _$ProjectGetRecordsByDateStateCopyWithImpl;
@useResult
$Res call({
 GetRecordsByDateResponse? getRecordsByDateResponse, BooleanStatus getRecordsByDateStatus
});




}
/// @nodoc
class _$ProjectGetRecordsByDateStateCopyWithImpl<$Res>
    implements $ProjectGetRecordsByDateStateCopyWith<$Res> {
  _$ProjectGetRecordsByDateStateCopyWithImpl(this._self, this._then);

  final ProjectGetRecordsByDateState _self;
  final $Res Function(ProjectGetRecordsByDateState) _then;

/// Create a copy of ProjectGetRecordsByDateState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getRecordsByDateResponse = freezed,Object? getRecordsByDateStatus = null,}) {
  return _then(_self.copyWith(
getRecordsByDateResponse: freezed == getRecordsByDateResponse ? _self.getRecordsByDateResponse : getRecordsByDateResponse // ignore: cast_nullable_to_non_nullable
as GetRecordsByDateResponse?,getRecordsByDateStatus: null == getRecordsByDateStatus ? _self.getRecordsByDateStatus : getRecordsByDateStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetRecordsByDateState].
extension ProjectGetRecordsByDateStatePatterns on ProjectGetRecordsByDateState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetRecordsByDateResponse? getRecordsByDateResponse,  BooleanStatus getRecordsByDateStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getRecordsByDateResponse,_that.getRecordsByDateStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetRecordsByDateResponse? getRecordsByDateResponse,  BooleanStatus getRecordsByDateStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getRecordsByDateResponse,_that.getRecordsByDateStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetRecordsByDateResponse? getRecordsByDateResponse,  BooleanStatus getRecordsByDateStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getRecordsByDateResponse,_that.getRecordsByDateStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetRecordsByDateState {
  const _Initial({this.getRecordsByDateResponse, this.getRecordsByDateStatus = BooleanStatus.initial});
  

@override final  GetRecordsByDateResponse? getRecordsByDateResponse;
@override@JsonKey() final  BooleanStatus getRecordsByDateStatus;

/// Create a copy of ProjectGetRecordsByDateState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getRecordsByDateResponse, getRecordsByDateResponse) || other.getRecordsByDateResponse == getRecordsByDateResponse)&&(identical(other.getRecordsByDateStatus, getRecordsByDateStatus) || other.getRecordsByDateStatus == getRecordsByDateStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getRecordsByDateResponse,getRecordsByDateStatus);

@override
String toString() {
  return 'ProjectGetRecordsByDateState.initial(getRecordsByDateResponse: $getRecordsByDateResponse, getRecordsByDateStatus: $getRecordsByDateStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetRecordsByDateStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetRecordsByDateResponse? getRecordsByDateResponse, BooleanStatus getRecordsByDateStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetRecordsByDateState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getRecordsByDateResponse = freezed,Object? getRecordsByDateStatus = null,}) {
  return _then(_Initial(
getRecordsByDateResponse: freezed == getRecordsByDateResponse ? _self.getRecordsByDateResponse : getRecordsByDateResponse // ignore: cast_nullable_to_non_nullable
as GetRecordsByDateResponse?,getRecordsByDateStatus: null == getRecordsByDateStatus ? _self.getRecordsByDateStatus : getRecordsByDateStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
