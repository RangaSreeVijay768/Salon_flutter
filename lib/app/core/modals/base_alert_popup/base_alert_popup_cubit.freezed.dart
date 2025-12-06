// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_alert_popup_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BaseAlertPopupState {

 BooleanStatus get popupStatus;
/// Create a copy of BaseAlertPopupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseAlertPopupStateCopyWith<BaseAlertPopupState> get copyWith => _$BaseAlertPopupStateCopyWithImpl<BaseAlertPopupState>(this as BaseAlertPopupState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseAlertPopupState&&(identical(other.popupStatus, popupStatus) || other.popupStatus == popupStatus));
}


@override
int get hashCode => Object.hash(runtimeType,popupStatus);

@override
String toString() {
  return 'BaseAlertPopupState(popupStatus: $popupStatus)';
}


}

/// @nodoc
abstract mixin class $BaseAlertPopupStateCopyWith<$Res>  {
  factory $BaseAlertPopupStateCopyWith(BaseAlertPopupState value, $Res Function(BaseAlertPopupState) _then) = _$BaseAlertPopupStateCopyWithImpl;
@useResult
$Res call({
 BooleanStatus popupStatus
});




}
/// @nodoc
class _$BaseAlertPopupStateCopyWithImpl<$Res>
    implements $BaseAlertPopupStateCopyWith<$Res> {
  _$BaseAlertPopupStateCopyWithImpl(this._self, this._then);

  final BaseAlertPopupState _self;
  final $Res Function(BaseAlertPopupState) _then;

/// Create a copy of BaseAlertPopupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? popupStatus = null,}) {
  return _then(_self.copyWith(
popupStatus: null == popupStatus ? _self.popupStatus : popupStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [BaseAlertPopupState].
extension BaseAlertPopupStatePatterns on BaseAlertPopupState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( BooleanStatus popupStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.popupStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( BooleanStatus popupStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.popupStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( BooleanStatus popupStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.popupStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements BaseAlertPopupState {
  const _Initial({this.popupStatus = BooleanStatus.active});
  

@override@JsonKey() final  BooleanStatus popupStatus;

/// Create a copy of BaseAlertPopupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.popupStatus, popupStatus) || other.popupStatus == popupStatus));
}


@override
int get hashCode => Object.hash(runtimeType,popupStatus);

@override
String toString() {
  return 'BaseAlertPopupState.initial(popupStatus: $popupStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $BaseAlertPopupStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 BooleanStatus popupStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of BaseAlertPopupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? popupStatus = null,}) {
  return _then(_Initial(
popupStatus: null == popupStatus ? _self.popupStatus : popupStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
