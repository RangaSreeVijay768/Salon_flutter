// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'projects_employees_screen_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectsEmployeesScreenState {

 ProjectGetAllEmployeesState? get projectGetAllEmployeesState; String? get searchText;
/// Create a copy of ProjectsEmployeesScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectsEmployeesScreenStateCopyWith<ProjectsEmployeesScreenState> get copyWith => _$ProjectsEmployeesScreenStateCopyWithImpl<ProjectsEmployeesScreenState>(this as ProjectsEmployeesScreenState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsEmployeesScreenState&&(identical(other.projectGetAllEmployeesState, projectGetAllEmployeesState) || other.projectGetAllEmployeesState == projectGetAllEmployeesState)&&(identical(other.searchText, searchText) || other.searchText == searchText));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllEmployeesState,searchText);

@override
String toString() {
  return 'ProjectsEmployeesScreenState(projectGetAllEmployeesState: $projectGetAllEmployeesState, searchText: $searchText)';
}


}

/// @nodoc
abstract mixin class $ProjectsEmployeesScreenStateCopyWith<$Res>  {
  factory $ProjectsEmployeesScreenStateCopyWith(ProjectsEmployeesScreenState value, $Res Function(ProjectsEmployeesScreenState) _then) = _$ProjectsEmployeesScreenStateCopyWithImpl;
@useResult
$Res call({
 ProjectGetAllEmployeesState? projectGetAllEmployeesState, String? searchText
});


$ProjectGetAllEmployeesStateCopyWith<$Res>? get projectGetAllEmployeesState;

}
/// @nodoc
class _$ProjectsEmployeesScreenStateCopyWithImpl<$Res>
    implements $ProjectsEmployeesScreenStateCopyWith<$Res> {
  _$ProjectsEmployeesScreenStateCopyWithImpl(this._self, this._then);

  final ProjectsEmployeesScreenState _self;
  final $Res Function(ProjectsEmployeesScreenState) _then;

/// Create a copy of ProjectsEmployeesScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectGetAllEmployeesState = freezed,Object? searchText = freezed,}) {
  return _then(_self.copyWith(
projectGetAllEmployeesState: freezed == projectGetAllEmployeesState ? _self.projectGetAllEmployeesState : projectGetAllEmployeesState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllEmployeesState?,searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ProjectsEmployeesScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllEmployeesStateCopyWith<$Res>? get projectGetAllEmployeesState {
    if (_self.projectGetAllEmployeesState == null) {
    return null;
  }

  return $ProjectGetAllEmployeesStateCopyWith<$Res>(_self.projectGetAllEmployeesState!, (value) {
    return _then(_self.copyWith(projectGetAllEmployeesState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectsEmployeesScreenState].
extension ProjectsEmployeesScreenStatePatterns on ProjectsEmployeesScreenState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProjectGetAllEmployeesState? projectGetAllEmployeesState,  String? searchText)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllEmployeesState,_that.searchText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProjectGetAllEmployeesState? projectGetAllEmployeesState,  String? searchText)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.projectGetAllEmployeesState,_that.searchText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProjectGetAllEmployeesState? projectGetAllEmployeesState,  String? searchText)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllEmployeesState,_that.searchText);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectsEmployeesScreenState {
  const _Initial({this.projectGetAllEmployeesState, this.searchText});
  

@override final  ProjectGetAllEmployeesState? projectGetAllEmployeesState;
@override final  String? searchText;

/// Create a copy of ProjectsEmployeesScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.projectGetAllEmployeesState, projectGetAllEmployeesState) || other.projectGetAllEmployeesState == projectGetAllEmployeesState)&&(identical(other.searchText, searchText) || other.searchText == searchText));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllEmployeesState,searchText);

@override
String toString() {
  return 'ProjectsEmployeesScreenState.initial(projectGetAllEmployeesState: $projectGetAllEmployeesState, searchText: $searchText)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectsEmployeesScreenStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 ProjectGetAllEmployeesState? projectGetAllEmployeesState, String? searchText
});


@override $ProjectGetAllEmployeesStateCopyWith<$Res>? get projectGetAllEmployeesState;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectsEmployeesScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectGetAllEmployeesState = freezed,Object? searchText = freezed,}) {
  return _then(_Initial(
projectGetAllEmployeesState: freezed == projectGetAllEmployeesState ? _self.projectGetAllEmployeesState : projectGetAllEmployeesState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllEmployeesState?,searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ProjectsEmployeesScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllEmployeesStateCopyWith<$Res>? get projectGetAllEmployeesState {
    if (_self.projectGetAllEmployeesState == null) {
    return null;
  }

  return $ProjectGetAllEmployeesStateCopyWith<$Res>(_self.projectGetAllEmployeesState!, (value) {
    return _then(_self.copyWith(projectGetAllEmployeesState: value));
  });
}
}

// dart format on
