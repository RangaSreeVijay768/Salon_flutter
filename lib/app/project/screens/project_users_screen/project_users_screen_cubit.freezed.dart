// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_users_screen_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectUsersScreenState {

 ProjectGetAllUsersState? get projectGetAllUsersState; String? get userSearchText;
/// Create a copy of ProjectUsersScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectUsersScreenStateCopyWith<ProjectUsersScreenState> get copyWith => _$ProjectUsersScreenStateCopyWithImpl<ProjectUsersScreenState>(this as ProjectUsersScreenState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectUsersScreenState&&(identical(other.projectGetAllUsersState, projectGetAllUsersState) || other.projectGetAllUsersState == projectGetAllUsersState)&&(identical(other.userSearchText, userSearchText) || other.userSearchText == userSearchText));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllUsersState,userSearchText);

@override
String toString() {
  return 'ProjectUsersScreenState(projectGetAllUsersState: $projectGetAllUsersState, userSearchText: $userSearchText)';
}


}

/// @nodoc
abstract mixin class $ProjectUsersScreenStateCopyWith<$Res>  {
  factory $ProjectUsersScreenStateCopyWith(ProjectUsersScreenState value, $Res Function(ProjectUsersScreenState) _then) = _$ProjectUsersScreenStateCopyWithImpl;
@useResult
$Res call({
 ProjectGetAllUsersState? projectGetAllUsersState, String? userSearchText
});


$ProjectGetAllUsersStateCopyWith<$Res>? get projectGetAllUsersState;

}
/// @nodoc
class _$ProjectUsersScreenStateCopyWithImpl<$Res>
    implements $ProjectUsersScreenStateCopyWith<$Res> {
  _$ProjectUsersScreenStateCopyWithImpl(this._self, this._then);

  final ProjectUsersScreenState _self;
  final $Res Function(ProjectUsersScreenState) _then;

/// Create a copy of ProjectUsersScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectGetAllUsersState = freezed,Object? userSearchText = freezed,}) {
  return _then(_self.copyWith(
projectGetAllUsersState: freezed == projectGetAllUsersState ? _self.projectGetAllUsersState : projectGetAllUsersState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllUsersState?,userSearchText: freezed == userSearchText ? _self.userSearchText : userSearchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ProjectUsersScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllUsersStateCopyWith<$Res>? get projectGetAllUsersState {
    if (_self.projectGetAllUsersState == null) {
    return null;
  }

  return $ProjectGetAllUsersStateCopyWith<$Res>(_self.projectGetAllUsersState!, (value) {
    return _then(_self.copyWith(projectGetAllUsersState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectUsersScreenState].
extension ProjectUsersScreenStatePatterns on ProjectUsersScreenState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProjectGetAllUsersState? projectGetAllUsersState,  String? userSearchText)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllUsersState,_that.userSearchText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProjectGetAllUsersState? projectGetAllUsersState,  String? userSearchText)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.projectGetAllUsersState,_that.userSearchText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProjectGetAllUsersState? projectGetAllUsersState,  String? userSearchText)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllUsersState,_that.userSearchText);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectUsersScreenState {
  const _Initial({this.projectGetAllUsersState, this.userSearchText});
  

@override final  ProjectGetAllUsersState? projectGetAllUsersState;
@override final  String? userSearchText;

/// Create a copy of ProjectUsersScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.projectGetAllUsersState, projectGetAllUsersState) || other.projectGetAllUsersState == projectGetAllUsersState)&&(identical(other.userSearchText, userSearchText) || other.userSearchText == userSearchText));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllUsersState,userSearchText);

@override
String toString() {
  return 'ProjectUsersScreenState.initial(projectGetAllUsersState: $projectGetAllUsersState, userSearchText: $userSearchText)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectUsersScreenStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 ProjectGetAllUsersState? projectGetAllUsersState, String? userSearchText
});


@override $ProjectGetAllUsersStateCopyWith<$Res>? get projectGetAllUsersState;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectUsersScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectGetAllUsersState = freezed,Object? userSearchText = freezed,}) {
  return _then(_Initial(
projectGetAllUsersState: freezed == projectGetAllUsersState ? _self.projectGetAllUsersState : projectGetAllUsersState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllUsersState?,userSearchText: freezed == userSearchText ? _self.userSearchText : userSearchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ProjectUsersScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllUsersStateCopyWith<$Res>? get projectGetAllUsersState {
    if (_self.projectGetAllUsersState == null) {
    return null;
  }

  return $ProjectGetAllUsersStateCopyWith<$Res>(_self.projectGetAllUsersState!, (value) {
    return _then(_self.copyWith(projectGetAllUsersState: value));
  });
}
}

// dart format on
