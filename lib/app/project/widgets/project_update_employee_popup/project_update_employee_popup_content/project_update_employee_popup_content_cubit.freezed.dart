// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_update_employee_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectUpdateEmployeePopupContentState {

 bool? get loadingButton; String? get customRoleName; String? get selectedRole; String? get employeeName; UpdateEmployeeResponse? get updateEmployeeResponse; BooleanStatus get updateEmployeeStatus;
/// Create a copy of ProjectUpdateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectUpdateEmployeePopupContentStateCopyWith<ProjectUpdateEmployeePopupContentState> get copyWith => _$ProjectUpdateEmployeePopupContentStateCopyWithImpl<ProjectUpdateEmployeePopupContentState>(this as ProjectUpdateEmployeePopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectUpdateEmployeePopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.customRoleName, customRoleName) || other.customRoleName == customRoleName)&&(identical(other.selectedRole, selectedRole) || other.selectedRole == selectedRole)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.updateEmployeeResponse, updateEmployeeResponse) || other.updateEmployeeResponse == updateEmployeeResponse)&&(identical(other.updateEmployeeStatus, updateEmployeeStatus) || other.updateEmployeeStatus == updateEmployeeStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,customRoleName,selectedRole,employeeName,updateEmployeeResponse,updateEmployeeStatus);

@override
String toString() {
  return 'ProjectUpdateEmployeePopupContentState(loadingButton: $loadingButton, customRoleName: $customRoleName, selectedRole: $selectedRole, employeeName: $employeeName, updateEmployeeResponse: $updateEmployeeResponse, updateEmployeeStatus: $updateEmployeeStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectUpdateEmployeePopupContentStateCopyWith<$Res>  {
  factory $ProjectUpdateEmployeePopupContentStateCopyWith(ProjectUpdateEmployeePopupContentState value, $Res Function(ProjectUpdateEmployeePopupContentState) _then) = _$ProjectUpdateEmployeePopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, String? customRoleName, String? selectedRole, String? employeeName, UpdateEmployeeResponse? updateEmployeeResponse, BooleanStatus updateEmployeeStatus
});




}
/// @nodoc
class _$ProjectUpdateEmployeePopupContentStateCopyWithImpl<$Res>
    implements $ProjectUpdateEmployeePopupContentStateCopyWith<$Res> {
  _$ProjectUpdateEmployeePopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectUpdateEmployeePopupContentState _self;
  final $Res Function(ProjectUpdateEmployeePopupContentState) _then;

/// Create a copy of ProjectUpdateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? customRoleName = freezed,Object? selectedRole = freezed,Object? employeeName = freezed,Object? updateEmployeeResponse = freezed,Object? updateEmployeeStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,customRoleName: freezed == customRoleName ? _self.customRoleName : customRoleName // ignore: cast_nullable_to_non_nullable
as String?,selectedRole: freezed == selectedRole ? _self.selectedRole : selectedRole // ignore: cast_nullable_to_non_nullable
as String?,employeeName: freezed == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String?,updateEmployeeResponse: freezed == updateEmployeeResponse ? _self.updateEmployeeResponse : updateEmployeeResponse // ignore: cast_nullable_to_non_nullable
as UpdateEmployeeResponse?,updateEmployeeStatus: null == updateEmployeeStatus ? _self.updateEmployeeStatus : updateEmployeeStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectUpdateEmployeePopupContentState].
extension ProjectUpdateEmployeePopupContentStatePatterns on ProjectUpdateEmployeePopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  String? customRoleName,  String? selectedRole,  String? employeeName,  UpdateEmployeeResponse? updateEmployeeResponse,  BooleanStatus updateEmployeeStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.customRoleName,_that.selectedRole,_that.employeeName,_that.updateEmployeeResponse,_that.updateEmployeeStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  String? customRoleName,  String? selectedRole,  String? employeeName,  UpdateEmployeeResponse? updateEmployeeResponse,  BooleanStatus updateEmployeeStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.customRoleName,_that.selectedRole,_that.employeeName,_that.updateEmployeeResponse,_that.updateEmployeeStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  String? customRoleName,  String? selectedRole,  String? employeeName,  UpdateEmployeeResponse? updateEmployeeResponse,  BooleanStatus updateEmployeeStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.customRoleName,_that.selectedRole,_that.employeeName,_that.updateEmployeeResponse,_that.updateEmployeeStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectUpdateEmployeePopupContentState {
  const _Initial({this.loadingButton, this.customRoleName, this.selectedRole, this.employeeName, this.updateEmployeeResponse, this.updateEmployeeStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  String? customRoleName;
@override final  String? selectedRole;
@override final  String? employeeName;
@override final  UpdateEmployeeResponse? updateEmployeeResponse;
@override@JsonKey() final  BooleanStatus updateEmployeeStatus;

/// Create a copy of ProjectUpdateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.customRoleName, customRoleName) || other.customRoleName == customRoleName)&&(identical(other.selectedRole, selectedRole) || other.selectedRole == selectedRole)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.updateEmployeeResponse, updateEmployeeResponse) || other.updateEmployeeResponse == updateEmployeeResponse)&&(identical(other.updateEmployeeStatus, updateEmployeeStatus) || other.updateEmployeeStatus == updateEmployeeStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,customRoleName,selectedRole,employeeName,updateEmployeeResponse,updateEmployeeStatus);

@override
String toString() {
  return 'ProjectUpdateEmployeePopupContentState.initial(loadingButton: $loadingButton, customRoleName: $customRoleName, selectedRole: $selectedRole, employeeName: $employeeName, updateEmployeeResponse: $updateEmployeeResponse, updateEmployeeStatus: $updateEmployeeStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectUpdateEmployeePopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, String? customRoleName, String? selectedRole, String? employeeName, UpdateEmployeeResponse? updateEmployeeResponse, BooleanStatus updateEmployeeStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectUpdateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? customRoleName = freezed,Object? selectedRole = freezed,Object? employeeName = freezed,Object? updateEmployeeResponse = freezed,Object? updateEmployeeStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,customRoleName: freezed == customRoleName ? _self.customRoleName : customRoleName // ignore: cast_nullable_to_non_nullable
as String?,selectedRole: freezed == selectedRole ? _self.selectedRole : selectedRole // ignore: cast_nullable_to_non_nullable
as String?,employeeName: freezed == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String?,updateEmployeeResponse: freezed == updateEmployeeResponse ? _self.updateEmployeeResponse : updateEmployeeResponse // ignore: cast_nullable_to_non_nullable
as UpdateEmployeeResponse?,updateEmployeeStatus: null == updateEmployeeStatus ? _self.updateEmployeeStatus : updateEmployeeStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
