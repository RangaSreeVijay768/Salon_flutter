// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_update_user_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectUpdateUserPopupContentState {

 bool? get loadingButton; UpdateUserResponse? get updateUserResponse; BooleanStatus get updateUserStatus; String? get userName; String? get userEmail; String? get userPassword; int? get userRole;
/// Create a copy of ProjectUpdateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectUpdateUserPopupContentStateCopyWith<ProjectUpdateUserPopupContentState> get copyWith => _$ProjectUpdateUserPopupContentStateCopyWithImpl<ProjectUpdateUserPopupContentState>(this as ProjectUpdateUserPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectUpdateUserPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.updateUserResponse, updateUserResponse) || other.updateUserResponse == updateUserResponse)&&(identical(other.updateUserStatus, updateUserStatus) || other.updateUserStatus == updateUserStatus)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.userPassword, userPassword) || other.userPassword == userPassword)&&(identical(other.userRole, userRole) || other.userRole == userRole));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,updateUserResponse,updateUserStatus,userName,userEmail,userPassword,userRole);

@override
String toString() {
  return 'ProjectUpdateUserPopupContentState(loadingButton: $loadingButton, updateUserResponse: $updateUserResponse, updateUserStatus: $updateUserStatus, userName: $userName, userEmail: $userEmail, userPassword: $userPassword, userRole: $userRole)';
}


}

/// @nodoc
abstract mixin class $ProjectUpdateUserPopupContentStateCopyWith<$Res>  {
  factory $ProjectUpdateUserPopupContentStateCopyWith(ProjectUpdateUserPopupContentState value, $Res Function(ProjectUpdateUserPopupContentState) _then) = _$ProjectUpdateUserPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, UpdateUserResponse? updateUserResponse, BooleanStatus updateUserStatus, String? userName, String? userEmail, String? userPassword, int? userRole
});




}
/// @nodoc
class _$ProjectUpdateUserPopupContentStateCopyWithImpl<$Res>
    implements $ProjectUpdateUserPopupContentStateCopyWith<$Res> {
  _$ProjectUpdateUserPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectUpdateUserPopupContentState _self;
  final $Res Function(ProjectUpdateUserPopupContentState) _then;

/// Create a copy of ProjectUpdateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? updateUserResponse = freezed,Object? updateUserStatus = null,Object? userName = freezed,Object? userEmail = freezed,Object? userPassword = freezed,Object? userRole = freezed,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,updateUserResponse: freezed == updateUserResponse ? _self.updateUserResponse : updateUserResponse // ignore: cast_nullable_to_non_nullable
as UpdateUserResponse?,updateUserStatus: null == updateUserStatus ? _self.updateUserStatus : updateUserStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,userPassword: freezed == userPassword ? _self.userPassword : userPassword // ignore: cast_nullable_to_non_nullable
as String?,userRole: freezed == userRole ? _self.userRole : userRole // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectUpdateUserPopupContentState].
extension ProjectUpdateUserPopupContentStatePatterns on ProjectUpdateUserPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  UpdateUserResponse? updateUserResponse,  BooleanStatus updateUserStatus,  String? userName,  String? userEmail,  String? userPassword,  int? userRole)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.updateUserResponse,_that.updateUserStatus,_that.userName,_that.userEmail,_that.userPassword,_that.userRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  UpdateUserResponse? updateUserResponse,  BooleanStatus updateUserStatus,  String? userName,  String? userEmail,  String? userPassword,  int? userRole)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.updateUserResponse,_that.updateUserStatus,_that.userName,_that.userEmail,_that.userPassword,_that.userRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  UpdateUserResponse? updateUserResponse,  BooleanStatus updateUserStatus,  String? userName,  String? userEmail,  String? userPassword,  int? userRole)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.updateUserResponse,_that.updateUserStatus,_that.userName,_that.userEmail,_that.userPassword,_that.userRole);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectUpdateUserPopupContentState {
  const _Initial({this.loadingButton, this.updateUserResponse, this.updateUserStatus = BooleanStatus.initial, this.userName, this.userEmail, this.userPassword, this.userRole});
  

@override final  bool? loadingButton;
@override final  UpdateUserResponse? updateUserResponse;
@override@JsonKey() final  BooleanStatus updateUserStatus;
@override final  String? userName;
@override final  String? userEmail;
@override final  String? userPassword;
@override final  int? userRole;

/// Create a copy of ProjectUpdateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.updateUserResponse, updateUserResponse) || other.updateUserResponse == updateUserResponse)&&(identical(other.updateUserStatus, updateUserStatus) || other.updateUserStatus == updateUserStatus)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.userPassword, userPassword) || other.userPassword == userPassword)&&(identical(other.userRole, userRole) || other.userRole == userRole));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,updateUserResponse,updateUserStatus,userName,userEmail,userPassword,userRole);

@override
String toString() {
  return 'ProjectUpdateUserPopupContentState.initial(loadingButton: $loadingButton, updateUserResponse: $updateUserResponse, updateUserStatus: $updateUserStatus, userName: $userName, userEmail: $userEmail, userPassword: $userPassword, userRole: $userRole)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectUpdateUserPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, UpdateUserResponse? updateUserResponse, BooleanStatus updateUserStatus, String? userName, String? userEmail, String? userPassword, int? userRole
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectUpdateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? updateUserResponse = freezed,Object? updateUserStatus = null,Object? userName = freezed,Object? userEmail = freezed,Object? userPassword = freezed,Object? userRole = freezed,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,updateUserResponse: freezed == updateUserResponse ? _self.updateUserResponse : updateUserResponse // ignore: cast_nullable_to_non_nullable
as UpdateUserResponse?,updateUserStatus: null == updateUserStatus ? _self.updateUserStatus : updateUserStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,userPassword: freezed == userPassword ? _self.userPassword : userPassword // ignore: cast_nullable_to_non_nullable
as String?,userRole: freezed == userRole ? _self.userRole : userRole // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
