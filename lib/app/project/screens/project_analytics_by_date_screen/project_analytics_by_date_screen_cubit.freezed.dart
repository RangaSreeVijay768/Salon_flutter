// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_analytics_by_date_screen_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectAnalyticsByDateScreenState {

 ProjectGetAllAnalyticsState? get projectGetAllAnalyticsState; DateTime? get startDate;
/// Create a copy of ProjectAnalyticsByDateScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectAnalyticsByDateScreenStateCopyWith<ProjectAnalyticsByDateScreenState> get copyWith => _$ProjectAnalyticsByDateScreenStateCopyWithImpl<ProjectAnalyticsByDateScreenState>(this as ProjectAnalyticsByDateScreenState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectAnalyticsByDateScreenState&&(identical(other.projectGetAllAnalyticsState, projectGetAllAnalyticsState) || other.projectGetAllAnalyticsState == projectGetAllAnalyticsState)&&(identical(other.startDate, startDate) || other.startDate == startDate));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllAnalyticsState,startDate);

@override
String toString() {
  return 'ProjectAnalyticsByDateScreenState(projectGetAllAnalyticsState: $projectGetAllAnalyticsState, startDate: $startDate)';
}


}

/// @nodoc
abstract mixin class $ProjectAnalyticsByDateScreenStateCopyWith<$Res>  {
  factory $ProjectAnalyticsByDateScreenStateCopyWith(ProjectAnalyticsByDateScreenState value, $Res Function(ProjectAnalyticsByDateScreenState) _then) = _$ProjectAnalyticsByDateScreenStateCopyWithImpl;
@useResult
$Res call({
 ProjectGetAllAnalyticsState? projectGetAllAnalyticsState, DateTime? startDate
});


$ProjectGetAllAnalyticsStateCopyWith<$Res>? get projectGetAllAnalyticsState;

}
/// @nodoc
class _$ProjectAnalyticsByDateScreenStateCopyWithImpl<$Res>
    implements $ProjectAnalyticsByDateScreenStateCopyWith<$Res> {
  _$ProjectAnalyticsByDateScreenStateCopyWithImpl(this._self, this._then);

  final ProjectAnalyticsByDateScreenState _self;
  final $Res Function(ProjectAnalyticsByDateScreenState) _then;

/// Create a copy of ProjectAnalyticsByDateScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectGetAllAnalyticsState = freezed,Object? startDate = freezed,}) {
  return _then(_self.copyWith(
projectGetAllAnalyticsState: freezed == projectGetAllAnalyticsState ? _self.projectGetAllAnalyticsState : projectGetAllAnalyticsState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllAnalyticsState?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ProjectAnalyticsByDateScreenState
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


/// Adds pattern-matching-related methods to [ProjectAnalyticsByDateScreenState].
extension ProjectAnalyticsByDateScreenStatePatterns on ProjectAnalyticsByDateScreenState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProjectGetAllAnalyticsState? projectGetAllAnalyticsState,  DateTime? startDate)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllAnalyticsState,_that.startDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProjectGetAllAnalyticsState? projectGetAllAnalyticsState,  DateTime? startDate)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.projectGetAllAnalyticsState,_that.startDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProjectGetAllAnalyticsState? projectGetAllAnalyticsState,  DateTime? startDate)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllAnalyticsState,_that.startDate);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectAnalyticsByDateScreenState {
  const _Initial({this.projectGetAllAnalyticsState, this.startDate});
  

@override final  ProjectGetAllAnalyticsState? projectGetAllAnalyticsState;
@override final  DateTime? startDate;

/// Create a copy of ProjectAnalyticsByDateScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.projectGetAllAnalyticsState, projectGetAllAnalyticsState) || other.projectGetAllAnalyticsState == projectGetAllAnalyticsState)&&(identical(other.startDate, startDate) || other.startDate == startDate));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllAnalyticsState,startDate);

@override
String toString() {
  return 'ProjectAnalyticsByDateScreenState.initial(projectGetAllAnalyticsState: $projectGetAllAnalyticsState, startDate: $startDate)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectAnalyticsByDateScreenStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 ProjectGetAllAnalyticsState? projectGetAllAnalyticsState, DateTime? startDate
});


@override $ProjectGetAllAnalyticsStateCopyWith<$Res>? get projectGetAllAnalyticsState;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectAnalyticsByDateScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectGetAllAnalyticsState = freezed,Object? startDate = freezed,}) {
  return _then(_Initial(
projectGetAllAnalyticsState: freezed == projectGetAllAnalyticsState ? _self.projectGetAllAnalyticsState : projectGetAllAnalyticsState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllAnalyticsState?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ProjectAnalyticsByDateScreenState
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
