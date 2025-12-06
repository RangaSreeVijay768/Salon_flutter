// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_services_dropdown_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectServicesDropdownState {

 String? get serviceId; List<String?>? get serviceIds;
/// Create a copy of ProjectServicesDropdownState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectServicesDropdownStateCopyWith<ProjectServicesDropdownState> get copyWith => _$ProjectServicesDropdownStateCopyWithImpl<ProjectServicesDropdownState>(this as ProjectServicesDropdownState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectServicesDropdownState&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&const DeepCollectionEquality().equals(other.serviceIds, serviceIds));
}


@override
int get hashCode => Object.hash(runtimeType,serviceId,const DeepCollectionEquality().hash(serviceIds));

@override
String toString() {
  return 'ProjectServicesDropdownState(serviceId: $serviceId, serviceIds: $serviceIds)';
}


}

/// @nodoc
abstract mixin class $ProjectServicesDropdownStateCopyWith<$Res>  {
  factory $ProjectServicesDropdownStateCopyWith(ProjectServicesDropdownState value, $Res Function(ProjectServicesDropdownState) _then) = _$ProjectServicesDropdownStateCopyWithImpl;
@useResult
$Res call({
 String? serviceId, List<String?>? serviceIds
});




}
/// @nodoc
class _$ProjectServicesDropdownStateCopyWithImpl<$Res>
    implements $ProjectServicesDropdownStateCopyWith<$Res> {
  _$ProjectServicesDropdownStateCopyWithImpl(this._self, this._then);

  final ProjectServicesDropdownState _self;
  final $Res Function(ProjectServicesDropdownState) _then;

/// Create a copy of ProjectServicesDropdownState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceId = freezed,Object? serviceIds = freezed,}) {
  return _then(_self.copyWith(
serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,serviceIds: freezed == serviceIds ? _self.serviceIds : serviceIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectServicesDropdownState].
extension ProjectServicesDropdownStatePatterns on ProjectServicesDropdownState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? serviceId,  List<String?>? serviceIds)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.serviceId,_that.serviceIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? serviceId,  List<String?>? serviceIds)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.serviceId,_that.serviceIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? serviceId,  List<String?>? serviceIds)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.serviceId,_that.serviceIds);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectServicesDropdownState {
  const _Initial({this.serviceId, final  List<String?>? serviceIds}): _serviceIds = serviceIds;
  

@override final  String? serviceId;
 final  List<String?>? _serviceIds;
@override List<String?>? get serviceIds {
  final value = _serviceIds;
  if (value == null) return null;
  if (_serviceIds is EqualUnmodifiableListView) return _serviceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProjectServicesDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&const DeepCollectionEquality().equals(other._serviceIds, _serviceIds));
}


@override
int get hashCode => Object.hash(runtimeType,serviceId,const DeepCollectionEquality().hash(_serviceIds));

@override
String toString() {
  return 'ProjectServicesDropdownState.initial(serviceId: $serviceId, serviceIds: $serviceIds)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectServicesDropdownStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String? serviceId, List<String?>? serviceIds
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectServicesDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceId = freezed,Object? serviceIds = freezed,}) {
  return _then(_Initial(
serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,serviceIds: freezed == serviceIds ? _self._serviceIds : serviceIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}


}

// dart format on
