// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_records_filters_sidesheet_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectRecordsFiltersSidesheetState {

 String? get paymentType; DateTime? get selectedDate; DateTime? get startDate; DateTime? get endDate; String? get customerId; String? get serviceId; String? get employeeId; String? get userId;
/// Create a copy of ProjectRecordsFiltersSidesheetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectRecordsFiltersSidesheetStateCopyWith<ProjectRecordsFiltersSidesheetState> get copyWith => _$ProjectRecordsFiltersSidesheetStateCopyWithImpl<ProjectRecordsFiltersSidesheetState>(this as ProjectRecordsFiltersSidesheetState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectRecordsFiltersSidesheetState&&(identical(other.paymentType, paymentType) || other.paymentType == paymentType)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,paymentType,selectedDate,startDate,endDate,customerId,serviceId,employeeId,userId);

@override
String toString() {
  return 'ProjectRecordsFiltersSidesheetState(paymentType: $paymentType, selectedDate: $selectedDate, startDate: $startDate, endDate: $endDate, customerId: $customerId, serviceId: $serviceId, employeeId: $employeeId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $ProjectRecordsFiltersSidesheetStateCopyWith<$Res>  {
  factory $ProjectRecordsFiltersSidesheetStateCopyWith(ProjectRecordsFiltersSidesheetState value, $Res Function(ProjectRecordsFiltersSidesheetState) _then) = _$ProjectRecordsFiltersSidesheetStateCopyWithImpl;
@useResult
$Res call({
 String? paymentType, DateTime? selectedDate, DateTime? startDate, DateTime? endDate, String? customerId, String? serviceId, String? employeeId, String? userId
});




}
/// @nodoc
class _$ProjectRecordsFiltersSidesheetStateCopyWithImpl<$Res>
    implements $ProjectRecordsFiltersSidesheetStateCopyWith<$Res> {
  _$ProjectRecordsFiltersSidesheetStateCopyWithImpl(this._self, this._then);

  final ProjectRecordsFiltersSidesheetState _self;
  final $Res Function(ProjectRecordsFiltersSidesheetState) _then;

/// Create a copy of ProjectRecordsFiltersSidesheetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentType = freezed,Object? selectedDate = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? customerId = freezed,Object? serviceId = freezed,Object? employeeId = freezed,Object? userId = freezed,}) {
  return _then(_self.copyWith(
paymentType: freezed == paymentType ? _self.paymentType : paymentType // ignore: cast_nullable_to_non_nullable
as String?,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectRecordsFiltersSidesheetState].
extension ProjectRecordsFiltersSidesheetStatePatterns on ProjectRecordsFiltersSidesheetState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? paymentType,  DateTime? selectedDate,  DateTime? startDate,  DateTime? endDate,  String? customerId,  String? serviceId,  String? employeeId,  String? userId)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.paymentType,_that.selectedDate,_that.startDate,_that.endDate,_that.customerId,_that.serviceId,_that.employeeId,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? paymentType,  DateTime? selectedDate,  DateTime? startDate,  DateTime? endDate,  String? customerId,  String? serviceId,  String? employeeId,  String? userId)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.paymentType,_that.selectedDate,_that.startDate,_that.endDate,_that.customerId,_that.serviceId,_that.employeeId,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? paymentType,  DateTime? selectedDate,  DateTime? startDate,  DateTime? endDate,  String? customerId,  String? serviceId,  String? employeeId,  String? userId)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.paymentType,_that.selectedDate,_that.startDate,_that.endDate,_that.customerId,_that.serviceId,_that.employeeId,_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectRecordsFiltersSidesheetState {
  const _Initial({this.paymentType, this.selectedDate, this.startDate, this.endDate, this.customerId, this.serviceId, this.employeeId, this.userId});
  

@override final  String? paymentType;
@override final  DateTime? selectedDate;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override final  String? customerId;
@override final  String? serviceId;
@override final  String? employeeId;
@override final  String? userId;

/// Create a copy of ProjectRecordsFiltersSidesheetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.paymentType, paymentType) || other.paymentType == paymentType)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,paymentType,selectedDate,startDate,endDate,customerId,serviceId,employeeId,userId);

@override
String toString() {
  return 'ProjectRecordsFiltersSidesheetState.initial(paymentType: $paymentType, selectedDate: $selectedDate, startDate: $startDate, endDate: $endDate, customerId: $customerId, serviceId: $serviceId, employeeId: $employeeId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectRecordsFiltersSidesheetStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String? paymentType, DateTime? selectedDate, DateTime? startDate, DateTime? endDate, String? customerId, String? serviceId, String? employeeId, String? userId
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectRecordsFiltersSidesheetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentType = freezed,Object? selectedDate = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? customerId = freezed,Object? serviceId = freezed,Object? employeeId = freezed,Object? userId = freezed,}) {
  return _then(_Initial(
paymentType: freezed == paymentType ? _self.paymentType : paymentType // ignore: cast_nullable_to_non_nullable
as String?,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
