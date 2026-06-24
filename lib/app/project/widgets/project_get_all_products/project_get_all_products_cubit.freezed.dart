// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_get_all_products_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectGetAllProductsState {

 GetAllProductsResponse? get getAllProductsResponse; BooleanStatus get getAllProductsStatus;
/// Create a copy of ProjectGetAllProductsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectGetAllProductsStateCopyWith<ProjectGetAllProductsState> get copyWith => _$ProjectGetAllProductsStateCopyWithImpl<ProjectGetAllProductsState>(this as ProjectGetAllProductsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectGetAllProductsState&&(identical(other.getAllProductsResponse, getAllProductsResponse) || other.getAllProductsResponse == getAllProductsResponse)&&(identical(other.getAllProductsStatus, getAllProductsStatus) || other.getAllProductsStatus == getAllProductsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllProductsResponse,getAllProductsStatus);

@override
String toString() {
  return 'ProjectGetAllProductsState(getAllProductsResponse: $getAllProductsResponse, getAllProductsStatus: $getAllProductsStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectGetAllProductsStateCopyWith<$Res>  {
  factory $ProjectGetAllProductsStateCopyWith(ProjectGetAllProductsState value, $Res Function(ProjectGetAllProductsState) _then) = _$ProjectGetAllProductsStateCopyWithImpl;
@useResult
$Res call({
 GetAllProductsResponse? getAllProductsResponse, BooleanStatus getAllProductsStatus
});




}
/// @nodoc
class _$ProjectGetAllProductsStateCopyWithImpl<$Res>
    implements $ProjectGetAllProductsStateCopyWith<$Res> {
  _$ProjectGetAllProductsStateCopyWithImpl(this._self, this._then);

  final ProjectGetAllProductsState _self;
  final $Res Function(ProjectGetAllProductsState) _then;

/// Create a copy of ProjectGetAllProductsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getAllProductsResponse = freezed,Object? getAllProductsStatus = null,}) {
  return _then(_self.copyWith(
getAllProductsResponse: freezed == getAllProductsResponse ? _self.getAllProductsResponse : getAllProductsResponse // ignore: cast_nullable_to_non_nullable
as GetAllProductsResponse?,getAllProductsStatus: null == getAllProductsStatus ? _self.getAllProductsStatus : getAllProductsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectGetAllProductsState].
extension ProjectGetAllProductsStatePatterns on ProjectGetAllProductsState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GetAllProductsResponse? getAllProductsResponse,  BooleanStatus getAllProductsStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllProductsResponse,_that.getAllProductsStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GetAllProductsResponse? getAllProductsResponse,  BooleanStatus getAllProductsStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.getAllProductsResponse,_that.getAllProductsStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GetAllProductsResponse? getAllProductsResponse,  BooleanStatus getAllProductsStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.getAllProductsResponse,_that.getAllProductsStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectGetAllProductsState {
  const _Initial({this.getAllProductsResponse, this.getAllProductsStatus = BooleanStatus.initial});
  

@override final  GetAllProductsResponse? getAllProductsResponse;
@override@JsonKey() final  BooleanStatus getAllProductsStatus;

/// Create a copy of ProjectGetAllProductsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.getAllProductsResponse, getAllProductsResponse) || other.getAllProductsResponse == getAllProductsResponse)&&(identical(other.getAllProductsStatus, getAllProductsStatus) || other.getAllProductsStatus == getAllProductsStatus));
}


@override
int get hashCode => Object.hash(runtimeType,getAllProductsResponse,getAllProductsStatus);

@override
String toString() {
  return 'ProjectGetAllProductsState.initial(getAllProductsResponse: $getAllProductsResponse, getAllProductsStatus: $getAllProductsStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectGetAllProductsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 GetAllProductsResponse? getAllProductsResponse, BooleanStatus getAllProductsStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectGetAllProductsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getAllProductsResponse = freezed,Object? getAllProductsStatus = null,}) {
  return _then(_Initial(
getAllProductsResponse: freezed == getAllProductsResponse ? _self.getAllProductsResponse : getAllProductsResponse // ignore: cast_nullable_to_non_nullable
as GetAllProductsResponse?,getAllProductsStatus: null == getAllProductsStatus ? _self.getAllProductsStatus : getAllProductsStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
