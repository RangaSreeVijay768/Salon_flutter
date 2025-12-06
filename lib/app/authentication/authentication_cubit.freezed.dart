// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authentication_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthenticationState {

 BooleanStatus get authenticationStatus; UserAccount? get userAccount;
/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthenticationStateCopyWith<AuthenticationState> get copyWith => _$AuthenticationStateCopyWithImpl<AuthenticationState>(this as AuthenticationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticationState&&(identical(other.authenticationStatus, authenticationStatus) || other.authenticationStatus == authenticationStatus)&&(identical(other.userAccount, userAccount) || other.userAccount == userAccount));
}


@override
int get hashCode => Object.hash(runtimeType,authenticationStatus,userAccount);

@override
String toString() {
  return 'AuthenticationState(authenticationStatus: $authenticationStatus, userAccount: $userAccount)';
}


}

/// @nodoc
abstract mixin class $AuthenticationStateCopyWith<$Res>  {
  factory $AuthenticationStateCopyWith(AuthenticationState value, $Res Function(AuthenticationState) _then) = _$AuthenticationStateCopyWithImpl;
@useResult
$Res call({
 BooleanStatus authenticationStatus, UserAccount? userAccount
});




}
/// @nodoc
class _$AuthenticationStateCopyWithImpl<$Res>
    implements $AuthenticationStateCopyWith<$Res> {
  _$AuthenticationStateCopyWithImpl(this._self, this._then);

  final AuthenticationState _self;
  final $Res Function(AuthenticationState) _then;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authenticationStatus = null,Object? userAccount = freezed,}) {
  return _then(_self.copyWith(
authenticationStatus: null == authenticationStatus ? _self.authenticationStatus : authenticationStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,userAccount: freezed == userAccount ? _self.userAccount : userAccount // ignore: cast_nullable_to_non_nullable
as UserAccount?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthenticationState].
extension AuthenticationStatePatterns on AuthenticationState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( BooleanStatus authenticationStatus,  UserAccount? userAccount)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.authenticationStatus,_that.userAccount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( BooleanStatus authenticationStatus,  UserAccount? userAccount)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.authenticationStatus,_that.userAccount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( BooleanStatus authenticationStatus,  UserAccount? userAccount)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.authenticationStatus,_that.userAccount);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AuthenticationState {
  const _Initial({this.authenticationStatus = BooleanStatus.initial, this.userAccount});
  

@override@JsonKey() final  BooleanStatus authenticationStatus;
@override final  UserAccount? userAccount;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.authenticationStatus, authenticationStatus) || other.authenticationStatus == authenticationStatus)&&(identical(other.userAccount, userAccount) || other.userAccount == userAccount));
}


@override
int get hashCode => Object.hash(runtimeType,authenticationStatus,userAccount);

@override
String toString() {
  return 'AuthenticationState.initial(authenticationStatus: $authenticationStatus, userAccount: $userAccount)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $AuthenticationStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 BooleanStatus authenticationStatus, UserAccount? userAccount
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authenticationStatus = null,Object? userAccount = freezed,}) {
  return _then(_Initial(
authenticationStatus: null == authenticationStatus ? _self.authenticationStatus : authenticationStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,userAccount: freezed == userAccount ? _self.userAccount : userAccount // ignore: cast_nullable_to_non_nullable
as UserAccount?,
  ));
}


}

// dart format on
