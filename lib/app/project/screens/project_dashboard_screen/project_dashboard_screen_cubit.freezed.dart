// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_dashboard_screen_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectDashboardScreenState {

 ProjectGetAllAnalyticsState? get projectGetAllAnalyticsState;
/// Create a copy of ProjectDashboardScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectDashboardScreenStateCopyWith<ProjectDashboardScreenState> get copyWith => _$ProjectDashboardScreenStateCopyWithImpl<ProjectDashboardScreenState>(this as ProjectDashboardScreenState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectDashboardScreenState&&(identical(other.projectGetAllAnalyticsState, projectGetAllAnalyticsState) || other.projectGetAllAnalyticsState == projectGetAllAnalyticsState));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllAnalyticsState);

@override
String toString() {
  return 'ProjectDashboardScreenState(projectGetAllAnalyticsState: $projectGetAllAnalyticsState)';
}


}

/// @nodoc
abstract mixin class $ProjectDashboardScreenStateCopyWith<$Res>  {
  factory $ProjectDashboardScreenStateCopyWith(ProjectDashboardScreenState value, $Res Function(ProjectDashboardScreenState) _then) = _$ProjectDashboardScreenStateCopyWithImpl;
@useResult
$Res call({
 ProjectGetAllAnalyticsState? projectGetAllAnalyticsState
});


$ProjectGetAllAnalyticsStateCopyWith<$Res>? get projectGetAllAnalyticsState;

}
/// @nodoc
class _$ProjectDashboardScreenStateCopyWithImpl<$Res>
    implements $ProjectDashboardScreenStateCopyWith<$Res> {
  _$ProjectDashboardScreenStateCopyWithImpl(this._self, this._then);

  final ProjectDashboardScreenState _self;
  final $Res Function(ProjectDashboardScreenState) _then;

/// Create a copy of ProjectDashboardScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectGetAllAnalyticsState = freezed,}) {
  return _then(_self.copyWith(
projectGetAllAnalyticsState: freezed == projectGetAllAnalyticsState ? _self.projectGetAllAnalyticsState : projectGetAllAnalyticsState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllAnalyticsState?,
  ));
}
/// Create a copy of ProjectDashboardScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllAnalyticsStateCopyWith<$Res>? get projectGetAllAnalyticsState {
    if (_self.projectGetAllAnalyticsState == null) {
    return null;
  }

  return $ProjectGetAllAnalyticsStateCopyWith<$Res>(_self.projectGetAllAnalyticsState!, (value) {
    return _then(_self.copyWith(projectGetAllAnalyticsState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectDashboardScreenState].
extension ProjectDashboardScreenStatePatterns on ProjectDashboardScreenState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProjectGetAllAnalyticsState? projectGetAllAnalyticsState)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllAnalyticsState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProjectGetAllAnalyticsState? projectGetAllAnalyticsState)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.projectGetAllAnalyticsState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProjectGetAllAnalyticsState? projectGetAllAnalyticsState)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllAnalyticsState);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectDashboardScreenState {
  const _Initial({this.projectGetAllAnalyticsState});
  

@override final  ProjectGetAllAnalyticsState? projectGetAllAnalyticsState;

/// Create a copy of ProjectDashboardScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.projectGetAllAnalyticsState, projectGetAllAnalyticsState) || other.projectGetAllAnalyticsState == projectGetAllAnalyticsState));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllAnalyticsState);

@override
String toString() {
  return 'ProjectDashboardScreenState.initial(projectGetAllAnalyticsState: $projectGetAllAnalyticsState)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectDashboardScreenStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 ProjectGetAllAnalyticsState? projectGetAllAnalyticsState
});


@override $ProjectGetAllAnalyticsStateCopyWith<$Res>? get projectGetAllAnalyticsState;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectDashboardScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectGetAllAnalyticsState = freezed,}) {
  return _then(_Initial(
projectGetAllAnalyticsState: freezed == projectGetAllAnalyticsState ? _self.projectGetAllAnalyticsState : projectGetAllAnalyticsState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllAnalyticsState?,
  ));
}

/// Create a copy of ProjectDashboardScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllAnalyticsStateCopyWith<$Res>? get projectGetAllAnalyticsState {
    if (_self.projectGetAllAnalyticsState == null) {
    return null;
  }

  return $ProjectGetAllAnalyticsStateCopyWith<$Res>(_self.projectGetAllAnalyticsState!, (value) {
    return _then(_self.copyWith(projectGetAllAnalyticsState: value));
  });
}
}

// dart format on
