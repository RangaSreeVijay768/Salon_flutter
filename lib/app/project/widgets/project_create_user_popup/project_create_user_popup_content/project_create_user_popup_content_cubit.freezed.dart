// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_create_user_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectCreateUserPopupContentState {

 bool? get loadingButton; CreateUserResponse? get createUserResponse; BooleanStatus get createUserStatus; String? get userName; String? get userEmail; String? get userPassword; int? get userRole;
/// Create a copy of ProjectCreateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCreateUserPopupContentStateCopyWith<ProjectCreateUserPopupContentState> get copyWith => _$ProjectCreateUserPopupContentStateCopyWithImpl<ProjectCreateUserPopupContentState>(this as ProjectCreateUserPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCreateUserPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.createUserResponse, createUserResponse) || other.createUserResponse == createUserResponse)&&(identical(other.createUserStatus, createUserStatus) || other.createUserStatus == createUserStatus)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.userPassword, userPassword) || other.userPassword == userPassword)&&(identical(other.userRole, userRole) || other.userRole == userRole));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,createUserResponse,createUserStatus,userName,userEmail,userPassword,userRole);

@override
String toString() {
  return 'ProjectCreateUserPopupContentState(loadingButton: $loadingButton, createUserResponse: $createUserResponse, createUserStatus: $createUserStatus, userName: $userName, userEmail: $userEmail, userPassword: $userPassword, userRole: $userRole)';
}


}

/// @nodoc
abstract mixin class $ProjectCreateUserPopupContentStateCopyWith<$Res>  {
  factory $ProjectCreateUserPopupContentStateCopyWith(ProjectCreateUserPopupContentState value, $Res Function(ProjectCreateUserPopupContentState) _then) = _$ProjectCreateUserPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, CreateUserResponse? createUserResponse, BooleanStatus createUserStatus, String? userName, String? userEmail, String? userPassword, int? userRole
});




}
/// @nodoc
class _$ProjectCreateUserPopupContentStateCopyWithImpl<$Res>
    implements $ProjectCreateUserPopupContentStateCopyWith<$Res> {
  _$ProjectCreateUserPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectCreateUserPopupContentState _self;
  final $Res Function(ProjectCreateUserPopupContentState) _then;

/// Create a copy of ProjectCreateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? createUserResponse = freezed,Object? createUserStatus = null,Object? userName = freezed,Object? userEmail = freezed,Object? userPassword = freezed,Object? userRole = freezed,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,createUserResponse: freezed == createUserResponse ? _self.createUserResponse : createUserResponse // ignore: cast_nullable_to_non_nullable
as CreateUserResponse?,createUserStatus: null == createUserStatus ? _self.createUserStatus : createUserStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,userPassword: freezed == userPassword ? _self.userPassword : userPassword // ignore: cast_nullable_to_non_nullable
as String?,userRole: freezed == userRole ? _self.userRole : userRole // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectCreateUserPopupContentState].
extension ProjectCreateUserPopupContentStatePatterns on ProjectCreateUserPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  CreateUserResponse? createUserResponse,  BooleanStatus createUserStatus,  String? userName,  String? userEmail,  String? userPassword,  int? userRole)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.createUserResponse,_that.createUserStatus,_that.userName,_that.userEmail,_that.userPassword,_that.userRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  CreateUserResponse? createUserResponse,  BooleanStatus createUserStatus,  String? userName,  String? userEmail,  String? userPassword,  int? userRole)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.createUserResponse,_that.createUserStatus,_that.userName,_that.userEmail,_that.userPassword,_that.userRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  CreateUserResponse? createUserResponse,  BooleanStatus createUserStatus,  String? userName,  String? userEmail,  String? userPassword,  int? userRole)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.createUserResponse,_that.createUserStatus,_that.userName,_that.userEmail,_that.userPassword,_that.userRole);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectCreateUserPopupContentState {
  const _Initial({this.loadingButton, this.createUserResponse, this.createUserStatus = BooleanStatus.initial, this.userName, this.userEmail, this.userPassword, this.userRole});
  

@override final  bool? loadingButton;
@override final  CreateUserResponse? createUserResponse;
@override@JsonKey() final  BooleanStatus createUserStatus;
@override final  String? userName;
@override final  String? userEmail;
@override final  String? userPassword;
@override final  int? userRole;

/// Create a copy of ProjectCreateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.createUserResponse, createUserResponse) || other.createUserResponse == createUserResponse)&&(identical(other.createUserStatus, createUserStatus) || other.createUserStatus == createUserStatus)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.userPassword, userPassword) || other.userPassword == userPassword)&&(identical(other.userRole, userRole) || other.userRole == userRole));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,createUserResponse,createUserStatus,userName,userEmail,userPassword,userRole);

@override
String toString() {
  return 'ProjectCreateUserPopupContentState.initial(loadingButton: $loadingButton, createUserResponse: $createUserResponse, createUserStatus: $createUserStatus, userName: $userName, userEmail: $userEmail, userPassword: $userPassword, userRole: $userRole)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectCreateUserPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, CreateUserResponse? createUserResponse, BooleanStatus createUserStatus, String? userName, String? userEmail, String? userPassword, int? userRole
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectCreateUserPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? createUserResponse = freezed,Object? createUserStatus = null,Object? userName = freezed,Object? userEmail = freezed,Object? userPassword = freezed,Object? userRole = freezed,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,createUserResponse: freezed == createUserResponse ? _self.createUserResponse : createUserResponse // ignore: cast_nullable_to_non_nullable
as CreateUserResponse?,createUserStatus: null == createUserStatus ? _self.createUserStatus : createUserStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,userPassword: freezed == userPassword ? _self.userPassword : userPassword // ignore: cast_nullable_to_non_nullable
as String?,userRole: freezed == userRole ? _self.userRole : userRole // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
