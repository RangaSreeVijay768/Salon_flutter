// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_customers_dropdown_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectCustomersDropdownState {

 String? get customerId; List<String?>? get customerIds;
/// Create a copy of ProjectCustomersDropdownState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCustomersDropdownStateCopyWith<ProjectCustomersDropdownState> get copyWith => _$ProjectCustomersDropdownStateCopyWithImpl<ProjectCustomersDropdownState>(this as ProjectCustomersDropdownState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCustomersDropdownState&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other.customerIds, customerIds));
}


@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(customerIds));

@override
String toString() {
  return 'ProjectCustomersDropdownState(customerId: $customerId, customerIds: $customerIds)';
}


}

/// @nodoc
abstract mixin class $ProjectCustomersDropdownStateCopyWith<$Res>  {
  factory $ProjectCustomersDropdownStateCopyWith(ProjectCustomersDropdownState value, $Res Function(ProjectCustomersDropdownState) _then) = _$ProjectCustomersDropdownStateCopyWithImpl;
@useResult
$Res call({
 String? customerId, List<String?>? customerIds
});




}
/// @nodoc
class _$ProjectCustomersDropdownStateCopyWithImpl<$Res>
    implements $ProjectCustomersDropdownStateCopyWith<$Res> {
  _$ProjectCustomersDropdownStateCopyWithImpl(this._self, this._then);

  final ProjectCustomersDropdownState _self;
  final $Res Function(ProjectCustomersDropdownState) _then;

/// Create a copy of ProjectCustomersDropdownState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = freezed,Object? customerIds = freezed,}) {
  return _then(_self.copyWith(
customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerIds: freezed == customerIds ? _self.customerIds : customerIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectCustomersDropdownState].
extension ProjectCustomersDropdownStatePatterns on ProjectCustomersDropdownState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? customerId,  List<String?>? customerIds)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.customerId,_that.customerIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? customerId,  List<String?>? customerIds)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.customerId,_that.customerIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? customerId,  List<String?>? customerIds)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.customerId,_that.customerIds);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectCustomersDropdownState {
  const _Initial({this.customerId, final  List<String?>? customerIds}): _customerIds = customerIds;
  

@override final  String? customerId;
 final  List<String?>? _customerIds;
@override List<String?>? get customerIds {
  final value = _customerIds;
  if (value == null) return null;
  if (_customerIds is EqualUnmodifiableListView) return _customerIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProjectCustomersDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other._customerIds, _customerIds));
}


@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(_customerIds));

@override
String toString() {
  return 'ProjectCustomersDropdownState.initial(customerId: $customerId, customerIds: $customerIds)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectCustomersDropdownStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String? customerId, List<String?>? customerIds
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectCustomersDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = freezed,Object? customerIds = freezed,}) {
  return _then(_Initial(
customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerIds: freezed == customerIds ? _self._customerIds : customerIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}


}

// dart format on
