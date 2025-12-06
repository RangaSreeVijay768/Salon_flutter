// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_employees_dropdown_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectEmployeesDropdownState {

 String? get employeeId; List<String?>? get employeeIds;
/// Create a copy of ProjectEmployeesDropdownState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectEmployeesDropdownStateCopyWith<ProjectEmployeesDropdownState> get copyWith => _$ProjectEmployeesDropdownStateCopyWithImpl<ProjectEmployeesDropdownState>(this as ProjectEmployeesDropdownState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectEmployeesDropdownState&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&const DeepCollectionEquality().equals(other.employeeIds, employeeIds));
}


@override
int get hashCode => Object.hash(runtimeType,employeeId,const DeepCollectionEquality().hash(employeeIds));

@override
String toString() {
  return 'ProjectEmployeesDropdownState(employeeId: $employeeId, employeeIds: $employeeIds)';
}


}

/// @nodoc
abstract mixin class $ProjectEmployeesDropdownStateCopyWith<$Res>  {
  factory $ProjectEmployeesDropdownStateCopyWith(ProjectEmployeesDropdownState value, $Res Function(ProjectEmployeesDropdownState) _then) = _$ProjectEmployeesDropdownStateCopyWithImpl;
@useResult
$Res call({
 String? employeeId, List<String?>? employeeIds
});




}
/// @nodoc
class _$ProjectEmployeesDropdownStateCopyWithImpl<$Res>
    implements $ProjectEmployeesDropdownStateCopyWith<$Res> {
  _$ProjectEmployeesDropdownStateCopyWithImpl(this._self, this._then);

  final ProjectEmployeesDropdownState _self;
  final $Res Function(ProjectEmployeesDropdownState) _then;

/// Create a copy of ProjectEmployeesDropdownState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = freezed,Object? employeeIds = freezed,}) {
  return _then(_self.copyWith(
employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,employeeIds: freezed == employeeIds ? _self.employeeIds : employeeIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectEmployeesDropdownState].
extension ProjectEmployeesDropdownStatePatterns on ProjectEmployeesDropdownState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? employeeId,  List<String?>? employeeIds)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.employeeId,_that.employeeIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? employeeId,  List<String?>? employeeIds)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.employeeId,_that.employeeIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? employeeId,  List<String?>? employeeIds)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.employeeId,_that.employeeIds);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectEmployeesDropdownState {
  const _Initial({this.employeeId, final  List<String?>? employeeIds}): _employeeIds = employeeIds;
  

@override final  String? employeeId;
 final  List<String?>? _employeeIds;
@override List<String?>? get employeeIds {
  final value = _employeeIds;
  if (value == null) return null;
  if (_employeeIds is EqualUnmodifiableListView) return _employeeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProjectEmployeesDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&const DeepCollectionEquality().equals(other._employeeIds, _employeeIds));
}


@override
int get hashCode => Object.hash(runtimeType,employeeId,const DeepCollectionEquality().hash(_employeeIds));

@override
String toString() {
  return 'ProjectEmployeesDropdownState.initial(employeeId: $employeeId, employeeIds: $employeeIds)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectEmployeesDropdownStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String? employeeId, List<String?>? employeeIds
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectEmployeesDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = freezed,Object? employeeIds = freezed,}) {
  return _then(_Initial(
employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,employeeIds: freezed == employeeIds ? _self._employeeIds : employeeIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}


}

// dart format on
