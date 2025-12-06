// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_update_service_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectUpdateServicePopupContentState {

 bool? get loadingButton; UpdateServiceResponse? get updateServiceResponse; BooleanStatus get updateServiceStatus; String? get serviceName; int? get servicePrice;
/// Create a copy of ProjectUpdateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectUpdateServicePopupContentStateCopyWith<ProjectUpdateServicePopupContentState> get copyWith => _$ProjectUpdateServicePopupContentStateCopyWithImpl<ProjectUpdateServicePopupContentState>(this as ProjectUpdateServicePopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectUpdateServicePopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.updateServiceResponse, updateServiceResponse) || other.updateServiceResponse == updateServiceResponse)&&(identical(other.updateServiceStatus, updateServiceStatus) || other.updateServiceStatus == updateServiceStatus)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.servicePrice, servicePrice) || other.servicePrice == servicePrice));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,updateServiceResponse,updateServiceStatus,serviceName,servicePrice);

@override
String toString() {
  return 'ProjectUpdateServicePopupContentState(loadingButton: $loadingButton, updateServiceResponse: $updateServiceResponse, updateServiceStatus: $updateServiceStatus, serviceName: $serviceName, servicePrice: $servicePrice)';
}


}

/// @nodoc
abstract mixin class $ProjectUpdateServicePopupContentStateCopyWith<$Res>  {
  factory $ProjectUpdateServicePopupContentStateCopyWith(ProjectUpdateServicePopupContentState value, $Res Function(ProjectUpdateServicePopupContentState) _then) = _$ProjectUpdateServicePopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, UpdateServiceResponse? updateServiceResponse, BooleanStatus updateServiceStatus, String? serviceName, int? servicePrice
});




}
/// @nodoc
class _$ProjectUpdateServicePopupContentStateCopyWithImpl<$Res>
    implements $ProjectUpdateServicePopupContentStateCopyWith<$Res> {
  _$ProjectUpdateServicePopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectUpdateServicePopupContentState _self;
  final $Res Function(ProjectUpdateServicePopupContentState) _then;

/// Create a copy of ProjectUpdateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? updateServiceResponse = freezed,Object? updateServiceStatus = null,Object? serviceName = freezed,Object? servicePrice = freezed,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,updateServiceResponse: freezed == updateServiceResponse ? _self.updateServiceResponse : updateServiceResponse // ignore: cast_nullable_to_non_nullable
as UpdateServiceResponse?,updateServiceStatus: null == updateServiceStatus ? _self.updateServiceStatus : updateServiceStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,servicePrice: freezed == servicePrice ? _self.servicePrice : servicePrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectUpdateServicePopupContentState].
extension ProjectUpdateServicePopupContentStatePatterns on ProjectUpdateServicePopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  UpdateServiceResponse? updateServiceResponse,  BooleanStatus updateServiceStatus,  String? serviceName,  int? servicePrice)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.updateServiceResponse,_that.updateServiceStatus,_that.serviceName,_that.servicePrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  UpdateServiceResponse? updateServiceResponse,  BooleanStatus updateServiceStatus,  String? serviceName,  int? servicePrice)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.updateServiceResponse,_that.updateServiceStatus,_that.serviceName,_that.servicePrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  UpdateServiceResponse? updateServiceResponse,  BooleanStatus updateServiceStatus,  String? serviceName,  int? servicePrice)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.updateServiceResponse,_that.updateServiceStatus,_that.serviceName,_that.servicePrice);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectUpdateServicePopupContentState {
  const _Initial({this.loadingButton, this.updateServiceResponse, this.updateServiceStatus = BooleanStatus.initial, this.serviceName, this.servicePrice});
  

@override final  bool? loadingButton;
@override final  UpdateServiceResponse? updateServiceResponse;
@override@JsonKey() final  BooleanStatus updateServiceStatus;
@override final  String? serviceName;
@override final  int? servicePrice;

/// Create a copy of ProjectUpdateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.updateServiceResponse, updateServiceResponse) || other.updateServiceResponse == updateServiceResponse)&&(identical(other.updateServiceStatus, updateServiceStatus) || other.updateServiceStatus == updateServiceStatus)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.servicePrice, servicePrice) || other.servicePrice == servicePrice));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,updateServiceResponse,updateServiceStatus,serviceName,servicePrice);

@override
String toString() {
  return 'ProjectUpdateServicePopupContentState.initial(loadingButton: $loadingButton, updateServiceResponse: $updateServiceResponse, updateServiceStatus: $updateServiceStatus, serviceName: $serviceName, servicePrice: $servicePrice)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectUpdateServicePopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, UpdateServiceResponse? updateServiceResponse, BooleanStatus updateServiceStatus, String? serviceName, int? servicePrice
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectUpdateServicePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? updateServiceResponse = freezed,Object? updateServiceStatus = null,Object? serviceName = freezed,Object? servicePrice = freezed,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,updateServiceResponse: freezed == updateServiceResponse ? _self.updateServiceResponse : updateServiceResponse // ignore: cast_nullable_to_non_nullable
as UpdateServiceResponse?,updateServiceStatus: null == updateServiceStatus ? _self.updateServiceStatus : updateServiceStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,servicePrice: freezed == servicePrice ? _self.servicePrice : servicePrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
