// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_create_service_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectCreateServicePopupContentState {

 bool? get loadingButton; String? get serviceName; CreateServiceResponse? get createServiceResponse; BooleanStatus get createServiceStatus;
/// Create a copy of ProjectCreateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCreateServicePopupContentStateCopyWith<ProjectCreateServicePopupContentState> get copyWith => _$ProjectCreateServicePopupContentStateCopyWithImpl<ProjectCreateServicePopupContentState>(this as ProjectCreateServicePopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCreateServicePopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.createServiceResponse, createServiceResponse) || other.createServiceResponse == createServiceResponse)&&(identical(other.createServiceStatus, createServiceStatus) || other.createServiceStatus == createServiceStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,serviceName,createServiceResponse,createServiceStatus);

@override
String toString() {
  return 'ProjectCreateServicePopupContentState(loadingButton: $loadingButton, serviceName: $serviceName, createServiceResponse: $createServiceResponse, createServiceStatus: $createServiceStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectCreateServicePopupContentStateCopyWith<$Res>  {
  factory $ProjectCreateServicePopupContentStateCopyWith(ProjectCreateServicePopupContentState value, $Res Function(ProjectCreateServicePopupContentState) _then) = _$ProjectCreateServicePopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, String? serviceName, CreateServiceResponse? createServiceResponse, BooleanStatus createServiceStatus
});




}
/// @nodoc
class _$ProjectCreateServicePopupContentStateCopyWithImpl<$Res>
    implements $ProjectCreateServicePopupContentStateCopyWith<$Res> {
  _$ProjectCreateServicePopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectCreateServicePopupContentState _self;
  final $Res Function(ProjectCreateServicePopupContentState) _then;

/// Create a copy of ProjectCreateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? serviceName = freezed,Object? createServiceResponse = freezed,Object? createServiceStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,createServiceResponse: freezed == createServiceResponse ? _self.createServiceResponse : createServiceResponse // ignore: cast_nullable_to_non_nullable
as CreateServiceResponse?,createServiceStatus: null == createServiceStatus ? _self.createServiceStatus : createServiceStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectCreateServicePopupContentState].
extension ProjectCreateServicePopupContentStatePatterns on ProjectCreateServicePopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  String? serviceName,  CreateServiceResponse? createServiceResponse,  BooleanStatus createServiceStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.serviceName,_that.createServiceResponse,_that.createServiceStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  String? serviceName,  CreateServiceResponse? createServiceResponse,  BooleanStatus createServiceStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.serviceName,_that.createServiceResponse,_that.createServiceStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  String? serviceName,  CreateServiceResponse? createServiceResponse,  BooleanStatus createServiceStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.serviceName,_that.createServiceResponse,_that.createServiceStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectCreateServicePopupContentState {
  const _Initial({this.loadingButton, this.serviceName, this.createServiceResponse, this.createServiceStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  String? serviceName;
@override final  CreateServiceResponse? createServiceResponse;
@override@JsonKey() final  BooleanStatus createServiceStatus;

/// Create a copy of ProjectCreateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.createServiceResponse, createServiceResponse) || other.createServiceResponse == createServiceResponse)&&(identical(other.createServiceStatus, createServiceStatus) || other.createServiceStatus == createServiceStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,serviceName,createServiceResponse,createServiceStatus);

@override
String toString() {
  return 'ProjectCreateServicePopupContentState.initial(loadingButton: $loadingButton, serviceName: $serviceName, createServiceResponse: $createServiceResponse, createServiceStatus: $createServiceStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectCreateServicePopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, String? serviceName, CreateServiceResponse? createServiceResponse, BooleanStatus createServiceStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectCreateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? serviceName = freezed,Object? createServiceResponse = freezed,Object? createServiceStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,createServiceResponse: freezed == createServiceResponse ? _self.createServiceResponse : createServiceResponse // ignore: cast_nullable_to_non_nullable
as CreateServiceResponse?,createServiceStatus: null == createServiceStatus ? _self.createServiceStatus : createServiceStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
