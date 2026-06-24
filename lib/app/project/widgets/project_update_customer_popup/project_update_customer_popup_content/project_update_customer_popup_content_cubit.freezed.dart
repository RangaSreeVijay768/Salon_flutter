// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_update_customer_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectUpdateCustomerPopupContentState {

 bool? get loadingButton; String? get customerName; String? get mobileNumber; DateTime? get birthDate; DateTime? get anniversaryDate; UpdateCustomerResponse? get updateCustomerResponse; BooleanStatus get updateCustomerStatus;
/// Create a copy of ProjectUpdateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectUpdateCustomerPopupContentStateCopyWith<ProjectUpdateCustomerPopupContentState> get copyWith => _$ProjectUpdateCustomerPopupContentStateCopyWithImpl<ProjectUpdateCustomerPopupContentState>(this as ProjectUpdateCustomerPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectUpdateCustomerPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.mobileNumber, mobileNumber) || other.mobileNumber == mobileNumber)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.anniversaryDate, anniversaryDate) || other.anniversaryDate == anniversaryDate)&&(identical(other.updateCustomerResponse, updateCustomerResponse) || other.updateCustomerResponse == updateCustomerResponse)&&(identical(other.updateCustomerStatus, updateCustomerStatus) || other.updateCustomerStatus == updateCustomerStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,customerName,mobileNumber,birthDate,anniversaryDate,updateCustomerResponse,updateCustomerStatus);

@override
String toString() {
  return 'ProjectUpdateCustomerPopupContentState(loadingButton: $loadingButton, customerName: $customerName, mobileNumber: $mobileNumber, birthDate: $birthDate, anniversaryDate: $anniversaryDate, updateCustomerResponse: $updateCustomerResponse, updateCustomerStatus: $updateCustomerStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectUpdateCustomerPopupContentStateCopyWith<$Res>  {
  factory $ProjectUpdateCustomerPopupContentStateCopyWith(ProjectUpdateCustomerPopupContentState value, $Res Function(ProjectUpdateCustomerPopupContentState) _then) = _$ProjectUpdateCustomerPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, String? customerName, String? mobileNumber, DateTime? birthDate, DateTime? anniversaryDate, UpdateCustomerResponse? updateCustomerResponse, BooleanStatus updateCustomerStatus
});




}
/// @nodoc
class _$ProjectUpdateCustomerPopupContentStateCopyWithImpl<$Res>
    implements $ProjectUpdateCustomerPopupContentStateCopyWith<$Res> {
  _$ProjectUpdateCustomerPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectUpdateCustomerPopupContentState _self;
  final $Res Function(ProjectUpdateCustomerPopupContentState) _then;

/// Create a copy of ProjectUpdateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? customerName = freezed,Object? mobileNumber = freezed,Object? birthDate = freezed,Object? anniversaryDate = freezed,Object? updateCustomerResponse = freezed,Object? updateCustomerStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,mobileNumber: freezed == mobileNumber ? _self.mobileNumber : mobileNumber // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime?,anniversaryDate: freezed == anniversaryDate ? _self.anniversaryDate : anniversaryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,updateCustomerResponse: freezed == updateCustomerResponse ? _self.updateCustomerResponse : updateCustomerResponse // ignore: cast_nullable_to_non_nullable
as UpdateCustomerResponse?,updateCustomerStatus: null == updateCustomerStatus ? _self.updateCustomerStatus : updateCustomerStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectUpdateCustomerPopupContentState].
extension ProjectUpdateCustomerPopupContentStatePatterns on ProjectUpdateCustomerPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  String? customerName,  String? mobileNumber,  DateTime? birthDate,  DateTime? anniversaryDate,  UpdateCustomerResponse? updateCustomerResponse,  BooleanStatus updateCustomerStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.customerName,_that.mobileNumber,_that.birthDate,_that.anniversaryDate,_that.updateCustomerResponse,_that.updateCustomerStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  String? customerName,  String? mobileNumber,  DateTime? birthDate,  DateTime? anniversaryDate,  UpdateCustomerResponse? updateCustomerResponse,  BooleanStatus updateCustomerStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.customerName,_that.mobileNumber,_that.birthDate,_that.anniversaryDate,_that.updateCustomerResponse,_that.updateCustomerStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  String? customerName,  String? mobileNumber,  DateTime? birthDate,  DateTime? anniversaryDate,  UpdateCustomerResponse? updateCustomerResponse,  BooleanStatus updateCustomerStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.customerName,_that.mobileNumber,_that.birthDate,_that.anniversaryDate,_that.updateCustomerResponse,_that.updateCustomerStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectUpdateCustomerPopupContentState {
  const _Initial({this.loadingButton, this.customerName, this.mobileNumber, this.birthDate, this.anniversaryDate, this.updateCustomerResponse, this.updateCustomerStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  String? customerName;
@override final  String? mobileNumber;
@override final  DateTime? birthDate;
@override final  DateTime? anniversaryDate;
@override final  UpdateCustomerResponse? updateCustomerResponse;
@override@JsonKey() final  BooleanStatus updateCustomerStatus;

/// Create a copy of ProjectUpdateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.mobileNumber, mobileNumber) || other.mobileNumber == mobileNumber)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.anniversaryDate, anniversaryDate) || other.anniversaryDate == anniversaryDate)&&(identical(other.updateCustomerResponse, updateCustomerResponse) || other.updateCustomerResponse == updateCustomerResponse)&&(identical(other.updateCustomerStatus, updateCustomerStatus) || other.updateCustomerStatus == updateCustomerStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,customerName,mobileNumber,birthDate,anniversaryDate,updateCustomerResponse,updateCustomerStatus);

@override
String toString() {
  return 'ProjectUpdateCustomerPopupContentState.initial(loadingButton: $loadingButton, customerName: $customerName, mobileNumber: $mobileNumber, birthDate: $birthDate, anniversaryDate: $anniversaryDate, updateCustomerResponse: $updateCustomerResponse, updateCustomerStatus: $updateCustomerStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectUpdateCustomerPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, String? customerName, String? mobileNumber, DateTime? birthDate, DateTime? anniversaryDate, UpdateCustomerResponse? updateCustomerResponse, BooleanStatus updateCustomerStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectUpdateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? customerName = freezed,Object? mobileNumber = freezed,Object? birthDate = freezed,Object? anniversaryDate = freezed,Object? updateCustomerResponse = freezed,Object? updateCustomerStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,mobileNumber: freezed == mobileNumber ? _self.mobileNumber : mobileNumber // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime?,anniversaryDate: freezed == anniversaryDate ? _self.anniversaryDate : anniversaryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,updateCustomerResponse: freezed == updateCustomerResponse ? _self.updateCustomerResponse : updateCustomerResponse // ignore: cast_nullable_to_non_nullable
as UpdateCustomerResponse?,updateCustomerStatus: null == updateCustomerStatus ? _self.updateCustomerStatus : updateCustomerStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
