// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_create_customer_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectCreateCustomerPopupContentState {

 bool? get loadingButton; String? get customerName; String? get mobileNumber; DateTime? get birthDate; DateTime? get anniversaryDate; CreateCustomerResponse? get createCustomerResponse; BooleanStatus get createCustomerStatus;
/// Create a copy of ProjectCreateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCreateCustomerPopupContentStateCopyWith<ProjectCreateCustomerPopupContentState> get copyWith => _$ProjectCreateCustomerPopupContentStateCopyWithImpl<ProjectCreateCustomerPopupContentState>(this as ProjectCreateCustomerPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCreateCustomerPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.mobileNumber, mobileNumber) || other.mobileNumber == mobileNumber)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.anniversaryDate, anniversaryDate) || other.anniversaryDate == anniversaryDate)&&(identical(other.createCustomerResponse, createCustomerResponse) || other.createCustomerResponse == createCustomerResponse)&&(identical(other.createCustomerStatus, createCustomerStatus) || other.createCustomerStatus == createCustomerStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,customerName,mobileNumber,birthDate,anniversaryDate,createCustomerResponse,createCustomerStatus);

@override
String toString() {
  return 'ProjectCreateCustomerPopupContentState(loadingButton: $loadingButton, customerName: $customerName, mobileNumber: $mobileNumber, birthDate: $birthDate, anniversaryDate: $anniversaryDate, createCustomerResponse: $createCustomerResponse, createCustomerStatus: $createCustomerStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectCreateCustomerPopupContentStateCopyWith<$Res>  {
  factory $ProjectCreateCustomerPopupContentStateCopyWith(ProjectCreateCustomerPopupContentState value, $Res Function(ProjectCreateCustomerPopupContentState) _then) = _$ProjectCreateCustomerPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, String? customerName, String? mobileNumber, DateTime? birthDate, DateTime? anniversaryDate, CreateCustomerResponse? createCustomerResponse, BooleanStatus createCustomerStatus
});




}
/// @nodoc
class _$ProjectCreateCustomerPopupContentStateCopyWithImpl<$Res>
    implements $ProjectCreateCustomerPopupContentStateCopyWith<$Res> {
  _$ProjectCreateCustomerPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectCreateCustomerPopupContentState _self;
  final $Res Function(ProjectCreateCustomerPopupContentState) _then;

/// Create a copy of ProjectCreateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? customerName = freezed,Object? mobileNumber = freezed,Object? birthDate = freezed,Object? anniversaryDate = freezed,Object? createCustomerResponse = freezed,Object? createCustomerStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,mobileNumber: freezed == mobileNumber ? _self.mobileNumber : mobileNumber // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime?,anniversaryDate: freezed == anniversaryDate ? _self.anniversaryDate : anniversaryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createCustomerResponse: freezed == createCustomerResponse ? _self.createCustomerResponse : createCustomerResponse // ignore: cast_nullable_to_non_nullable
as CreateCustomerResponse?,createCustomerStatus: null == createCustomerStatus ? _self.createCustomerStatus : createCustomerStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectCreateCustomerPopupContentState].
extension ProjectCreateCustomerPopupContentStatePatterns on ProjectCreateCustomerPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  String? customerName,  String? mobileNumber,  DateTime? birthDate,  DateTime? anniversaryDate,  CreateCustomerResponse? createCustomerResponse,  BooleanStatus createCustomerStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.customerName,_that.mobileNumber,_that.birthDate,_that.anniversaryDate,_that.createCustomerResponse,_that.createCustomerStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  String? customerName,  String? mobileNumber,  DateTime? birthDate,  DateTime? anniversaryDate,  CreateCustomerResponse? createCustomerResponse,  BooleanStatus createCustomerStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.customerName,_that.mobileNumber,_that.birthDate,_that.anniversaryDate,_that.createCustomerResponse,_that.createCustomerStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  String? customerName,  String? mobileNumber,  DateTime? birthDate,  DateTime? anniversaryDate,  CreateCustomerResponse? createCustomerResponse,  BooleanStatus createCustomerStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.customerName,_that.mobileNumber,_that.birthDate,_that.anniversaryDate,_that.createCustomerResponse,_that.createCustomerStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectCreateCustomerPopupContentState {
  const _Initial({this.loadingButton, this.customerName, this.mobileNumber, this.birthDate, this.anniversaryDate, this.createCustomerResponse, this.createCustomerStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  String? customerName;
@override final  String? mobileNumber;
@override final  DateTime? birthDate;
@override final  DateTime? anniversaryDate;
@override final  CreateCustomerResponse? createCustomerResponse;
@override@JsonKey() final  BooleanStatus createCustomerStatus;

/// Create a copy of ProjectCreateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.mobileNumber, mobileNumber) || other.mobileNumber == mobileNumber)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.anniversaryDate, anniversaryDate) || other.anniversaryDate == anniversaryDate)&&(identical(other.createCustomerResponse, createCustomerResponse) || other.createCustomerResponse == createCustomerResponse)&&(identical(other.createCustomerStatus, createCustomerStatus) || other.createCustomerStatus == createCustomerStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,customerName,mobileNumber,birthDate,anniversaryDate,createCustomerResponse,createCustomerStatus);

@override
String toString() {
  return 'ProjectCreateCustomerPopupContentState.initial(loadingButton: $loadingButton, customerName: $customerName, mobileNumber: $mobileNumber, birthDate: $birthDate, anniversaryDate: $anniversaryDate, createCustomerResponse: $createCustomerResponse, createCustomerStatus: $createCustomerStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectCreateCustomerPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, String? customerName, String? mobileNumber, DateTime? birthDate, DateTime? anniversaryDate, CreateCustomerResponse? createCustomerResponse, BooleanStatus createCustomerStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectCreateCustomerPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? customerName = freezed,Object? mobileNumber = freezed,Object? birthDate = freezed,Object? anniversaryDate = freezed,Object? createCustomerResponse = freezed,Object? createCustomerStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,mobileNumber: freezed == mobileNumber ? _self.mobileNumber : mobileNumber // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime?,anniversaryDate: freezed == anniversaryDate ? _self.anniversaryDate : anniversaryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createCustomerResponse: freezed == createCustomerResponse ? _self.createCustomerResponse : createCustomerResponse // ignore: cast_nullable_to_non_nullable
as CreateCustomerResponse?,createCustomerStatus: null == createCustomerStatus ? _self.createCustomerStatus : createCustomerStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
