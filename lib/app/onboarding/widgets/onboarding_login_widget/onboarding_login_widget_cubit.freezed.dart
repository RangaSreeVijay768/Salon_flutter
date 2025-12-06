// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_login_widget_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingLoginWidgetState {

 UserLoginResponse? get userLoginResponse; BooleanStatus get userLoginStatus; String? get email; String? get password;
/// Create a copy of OnboardingLoginWidgetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingLoginWidgetStateCopyWith<OnboardingLoginWidgetState> get copyWith => _$OnboardingLoginWidgetStateCopyWithImpl<OnboardingLoginWidgetState>(this as OnboardingLoginWidgetState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingLoginWidgetState&&(identical(other.userLoginResponse, userLoginResponse) || other.userLoginResponse == userLoginResponse)&&(identical(other.userLoginStatus, userLoginStatus) || other.userLoginStatus == userLoginStatus)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,userLoginResponse,userLoginStatus,email,password);

@override
String toString() {
  return 'OnboardingLoginWidgetState(userLoginResponse: $userLoginResponse, userLoginStatus: $userLoginStatus, email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $OnboardingLoginWidgetStateCopyWith<$Res>  {
  factory $OnboardingLoginWidgetStateCopyWith(OnboardingLoginWidgetState value, $Res Function(OnboardingLoginWidgetState) _then) = _$OnboardingLoginWidgetStateCopyWithImpl;
@useResult
$Res call({
 UserLoginResponse? userLoginResponse, BooleanStatus userLoginStatus, String? email, String? password
});




}
/// @nodoc
class _$OnboardingLoginWidgetStateCopyWithImpl<$Res>
    implements $OnboardingLoginWidgetStateCopyWith<$Res> {
  _$OnboardingLoginWidgetStateCopyWithImpl(this._self, this._then);

  final OnboardingLoginWidgetState _self;
  final $Res Function(OnboardingLoginWidgetState) _then;

/// Create a copy of OnboardingLoginWidgetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userLoginResponse = freezed,Object? userLoginStatus = null,Object? email = freezed,Object? password = freezed,}) {
  return _then(_self.copyWith(
userLoginResponse: freezed == userLoginResponse ? _self.userLoginResponse : userLoginResponse // ignore: cast_nullable_to_non_nullable
as UserLoginResponse?,userLoginStatus: null == userLoginStatus ? _self.userLoginStatus : userLoginStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingLoginWidgetState].
extension OnboardingLoginWidgetStatePatterns on OnboardingLoginWidgetState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserLoginResponse? userLoginResponse,  BooleanStatus userLoginStatus,  String? email,  String? password)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.userLoginResponse,_that.userLoginStatus,_that.email,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserLoginResponse? userLoginResponse,  BooleanStatus userLoginStatus,  String? email,  String? password)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.userLoginResponse,_that.userLoginStatus,_that.email,_that.password);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserLoginResponse? userLoginResponse,  BooleanStatus userLoginStatus,  String? email,  String? password)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.userLoginResponse,_that.userLoginStatus,_that.email,_that.password);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements OnboardingLoginWidgetState {
  const _Initial({this.userLoginResponse, this.userLoginStatus = BooleanStatus.initial, this.email, this.password});
  

@override final  UserLoginResponse? userLoginResponse;
@override@JsonKey() final  BooleanStatus userLoginStatus;
@override final  String? email;
@override final  String? password;

/// Create a copy of OnboardingLoginWidgetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.userLoginResponse, userLoginResponse) || other.userLoginResponse == userLoginResponse)&&(identical(other.userLoginStatus, userLoginStatus) || other.userLoginStatus == userLoginStatus)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,userLoginResponse,userLoginStatus,email,password);

@override
String toString() {
  return 'OnboardingLoginWidgetState.initial(userLoginResponse: $userLoginResponse, userLoginStatus: $userLoginStatus, email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $OnboardingLoginWidgetStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 UserLoginResponse? userLoginResponse, BooleanStatus userLoginStatus, String? email, String? password
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of OnboardingLoginWidgetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userLoginResponse = freezed,Object? userLoginStatus = null,Object? email = freezed,Object? password = freezed,}) {
  return _then(_Initial(
userLoginResponse: freezed == userLoginResponse ? _self.userLoginResponse : userLoginResponse // ignore: cast_nullable_to_non_nullable
as UserLoginResponse?,userLoginStatus: null == userLoginStatus ? _self.userLoginStatus : userLoginStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
