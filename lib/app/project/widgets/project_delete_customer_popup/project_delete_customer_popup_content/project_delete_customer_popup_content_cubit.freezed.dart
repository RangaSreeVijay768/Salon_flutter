// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_delete_customer_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectDeleteCustomerPopupContentState {

 bool? get loadingButton; DeleteCustomerResponse? get deleteCustomerResponse; BooleanStatus get deleteCustomerStatus;
/// Create a copy of ProjectDeleteCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectDeleteCustomerPopupContentStateCopyWith<ProjectDeleteCustomerPopupContentState> get copyWith => _$ProjectDeleteCustomerPopupContentStateCopyWithImpl<ProjectDeleteCustomerPopupContentState>(this as ProjectDeleteCustomerPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectDeleteCustomerPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.deleteCustomerResponse, deleteCustomerResponse) || other.deleteCustomerResponse == deleteCustomerResponse)&&(identical(other.deleteCustomerStatus, deleteCustomerStatus) || other.deleteCustomerStatus == deleteCustomerStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,deleteCustomerResponse,deleteCustomerStatus);

@override
String toString() {
  return 'ProjectDeleteCustomerPopupContentState(loadingButton: $loadingButton, deleteCustomerResponse: $deleteCustomerResponse, deleteCustomerStatus: $deleteCustomerStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectDeleteCustomerPopupContentStateCopyWith<$Res>  {
  factory $ProjectDeleteCustomerPopupContentStateCopyWith(ProjectDeleteCustomerPopupContentState value, $Res Function(ProjectDeleteCustomerPopupContentState) _then) = _$ProjectDeleteCustomerPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, DeleteCustomerResponse? deleteCustomerResponse, BooleanStatus deleteCustomerStatus
});




}
/// @nodoc
class _$ProjectDeleteCustomerPopupContentStateCopyWithImpl<$Res>
    implements $ProjectDeleteCustomerPopupContentStateCopyWith<$Res> {
  _$ProjectDeleteCustomerPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectDeleteCustomerPopupContentState _self;
  final $Res Function(ProjectDeleteCustomerPopupContentState) _then;

/// Create a copy of ProjectDeleteCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? deleteCustomerResponse = freezed,Object? deleteCustomerStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,deleteCustomerResponse: freezed == deleteCustomerResponse ? _self.deleteCustomerResponse : deleteCustomerResponse // ignore: cast_nullable_to_non_nullable
as DeleteCustomerResponse?,deleteCustomerStatus: null == deleteCustomerStatus ? _self.deleteCustomerStatus : deleteCustomerStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectDeleteCustomerPopupContentState].
extension ProjectDeleteCustomerPopupContentStatePatterns on ProjectDeleteCustomerPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  DeleteCustomerResponse? deleteCustomerResponse,  BooleanStatus deleteCustomerStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.deleteCustomerResponse,_that.deleteCustomerStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  DeleteCustomerResponse? deleteCustomerResponse,  BooleanStatus deleteCustomerStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.deleteCustomerResponse,_that.deleteCustomerStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  DeleteCustomerResponse? deleteCustomerResponse,  BooleanStatus deleteCustomerStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.deleteCustomerResponse,_that.deleteCustomerStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectDeleteCustomerPopupContentState {
  const _Initial({this.loadingButton, this.deleteCustomerResponse, this.deleteCustomerStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  DeleteCustomerResponse? deleteCustomerResponse;
@override@JsonKey() final  BooleanStatus deleteCustomerStatus;

/// Create a copy of ProjectDeleteCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.deleteCustomerResponse, deleteCustomerResponse) || other.deleteCustomerResponse == deleteCustomerResponse)&&(identical(other.deleteCustomerStatus, deleteCustomerStatus) || other.deleteCustomerStatus == deleteCustomerStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,deleteCustomerResponse,deleteCustomerStatus);

@override
String toString() {
  return 'ProjectDeleteCustomerPopupContentState.initial(loadingButton: $loadingButton, deleteCustomerResponse: $deleteCustomerResponse, deleteCustomerStatus: $deleteCustomerStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectDeleteCustomerPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, DeleteCustomerResponse? deleteCustomerResponse, BooleanStatus deleteCustomerStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectDeleteCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? deleteCustomerResponse = freezed,Object? deleteCustomerStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,deleteCustomerResponse: freezed == deleteCustomerResponse ? _self.deleteCustomerResponse : deleteCustomerResponse // ignore: cast_nullable_to_non_nullable
as DeleteCustomerResponse?,deleteCustomerStatus: null == deleteCustomerStatus ? _self.deleteCustomerStatus : deleteCustomerStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
