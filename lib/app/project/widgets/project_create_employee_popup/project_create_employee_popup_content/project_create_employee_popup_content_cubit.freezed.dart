// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_create_employee_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectCreateEmployeePopupContentState {

 bool? get loadingButton; String? get selectedRole; String? get employeeName; String? get customRoleName; CreateEmployeeResponse? get createEmployeeResponse; BooleanStatus get createEmployeeStatus;
/// Create a copy of ProjectCreateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCreateEmployeePopupContentStateCopyWith<ProjectCreateEmployeePopupContentState> get copyWith => _$ProjectCreateEmployeePopupContentStateCopyWithImpl<ProjectCreateEmployeePopupContentState>(this as ProjectCreateEmployeePopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCreateEmployeePopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.selectedRole, selectedRole) || other.selectedRole == selectedRole)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.customRoleName, customRoleName) || other.customRoleName == customRoleName)&&(identical(other.createEmployeeResponse, createEmployeeResponse) || other.createEmployeeResponse == createEmployeeResponse)&&(identical(other.createEmployeeStatus, createEmployeeStatus) || other.createEmployeeStatus == createEmployeeStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,selectedRole,employeeName,customRoleName,createEmployeeResponse,createEmployeeStatus);

@override
String toString() {
  return 'ProjectCreateEmployeePopupContentState(loadingButton: $loadingButton, selectedRole: $selectedRole, employeeName: $employeeName, customRoleName: $customRoleName, createEmployeeResponse: $createEmployeeResponse, createEmployeeStatus: $createEmployeeStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectCreateEmployeePopupContentStateCopyWith<$Res>  {
  factory $ProjectCreateEmployeePopupContentStateCopyWith(ProjectCreateEmployeePopupContentState value, $Res Function(ProjectCreateEmployeePopupContentState) _then) = _$ProjectCreateEmployeePopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, String? selectedRole, String? employeeName, String? customRoleName, CreateEmployeeResponse? createEmployeeResponse, BooleanStatus createEmployeeStatus
});




}
/// @nodoc
class _$ProjectCreateEmployeePopupContentStateCopyWithImpl<$Res>
    implements $ProjectCreateEmployeePopupContentStateCopyWith<$Res> {
  _$ProjectCreateEmployeePopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectCreateEmployeePopupContentState _self;
  final $Res Function(ProjectCreateEmployeePopupContentState) _then;

/// Create a copy of ProjectCreateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? selectedRole = freezed,Object? employeeName = freezed,Object? customRoleName = freezed,Object? createEmployeeResponse = freezed,Object? createEmployeeStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,selectedRole: freezed == selectedRole ? _self.selectedRole : selectedRole // ignore: cast_nullable_to_non_nullable
as String?,employeeName: freezed == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String?,customRoleName: freezed == customRoleName ? _self.customRoleName : customRoleName // ignore: cast_nullable_to_non_nullable
as String?,createEmployeeResponse: freezed == createEmployeeResponse ? _self.createEmployeeResponse : createEmployeeResponse // ignore: cast_nullable_to_non_nullable
as CreateEmployeeResponse?,createEmployeeStatus: null == createEmployeeStatus ? _self.createEmployeeStatus : createEmployeeStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectCreateEmployeePopupContentState].
extension ProjectCreateEmployeePopupContentStatePatterns on ProjectCreateEmployeePopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  String? selectedRole,  String? employeeName,  String? customRoleName,  CreateEmployeeResponse? createEmployeeResponse,  BooleanStatus createEmployeeStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.selectedRole,_that.employeeName,_that.customRoleName,_that.createEmployeeResponse,_that.createEmployeeStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  String? selectedRole,  String? employeeName,  String? customRoleName,  CreateEmployeeResponse? createEmployeeResponse,  BooleanStatus createEmployeeStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.selectedRole,_that.employeeName,_that.customRoleName,_that.createEmployeeResponse,_that.createEmployeeStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  String? selectedRole,  String? employeeName,  String? customRoleName,  CreateEmployeeResponse? createEmployeeResponse,  BooleanStatus createEmployeeStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.selectedRole,_that.employeeName,_that.customRoleName,_that.createEmployeeResponse,_that.createEmployeeStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectCreateEmployeePopupContentState {
  const _Initial({this.loadingButton, this.selectedRole, this.employeeName, this.customRoleName, this.createEmployeeResponse, this.createEmployeeStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  String? selectedRole;
@override final  String? employeeName;
@override final  String? customRoleName;
@override final  CreateEmployeeResponse? createEmployeeResponse;
@override@JsonKey() final  BooleanStatus createEmployeeStatus;

/// Create a copy of ProjectCreateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.selectedRole, selectedRole) || other.selectedRole == selectedRole)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.customRoleName, customRoleName) || other.customRoleName == customRoleName)&&(identical(other.createEmployeeResponse, createEmployeeResponse) || other.createEmployeeResponse == createEmployeeResponse)&&(identical(other.createEmployeeStatus, createEmployeeStatus) || other.createEmployeeStatus == createEmployeeStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,selectedRole,employeeName,customRoleName,createEmployeeResponse,createEmployeeStatus);

@override
String toString() {
  return 'ProjectCreateEmployeePopupContentState.initial(loadingButton: $loadingButton, selectedRole: $selectedRole, employeeName: $employeeName, customRoleName: $customRoleName, createEmployeeResponse: $createEmployeeResponse, createEmployeeStatus: $createEmployeeStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectCreateEmployeePopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, String? selectedRole, String? employeeName, String? customRoleName, CreateEmployeeResponse? createEmployeeResponse, BooleanStatus createEmployeeStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectCreateEmployeePopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? selectedRole = freezed,Object? employeeName = freezed,Object? customRoleName = freezed,Object? createEmployeeResponse = freezed,Object? createEmployeeStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,selectedRole: freezed == selectedRole ? _self.selectedRole : selectedRole // ignore: cast_nullable_to_non_nullable
as String?,employeeName: freezed == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String?,customRoleName: freezed == customRoleName ? _self.customRoleName : customRoleName // ignore: cast_nullable_to_non_nullable
as String?,createEmployeeResponse: freezed == createEmployeeResponse ? _self.createEmployeeResponse : createEmployeeResponse // ignore: cast_nullable_to_non_nullable
as CreateEmployeeResponse?,createEmployeeStatus: null == createEmployeeStatus ? _self.createEmployeeStatus : createEmployeeStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
