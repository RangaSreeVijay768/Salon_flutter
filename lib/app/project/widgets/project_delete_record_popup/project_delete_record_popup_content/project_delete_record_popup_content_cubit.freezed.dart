// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_delete_record_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectDeleteRecordPopupContentState {

 bool? get loadingButton; DeleteRecordResponse? get deleteRecordResponse; BooleanStatus get deleteRecordStatus;
/// Create a copy of ProjectDeleteRecordPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectDeleteRecordPopupContentStateCopyWith<ProjectDeleteRecordPopupContentState> get copyWith => _$ProjectDeleteRecordPopupContentStateCopyWithImpl<ProjectDeleteRecordPopupContentState>(this as ProjectDeleteRecordPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectDeleteRecordPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.deleteRecordResponse, deleteRecordResponse) || other.deleteRecordResponse == deleteRecordResponse)&&(identical(other.deleteRecordStatus, deleteRecordStatus) || other.deleteRecordStatus == deleteRecordStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,deleteRecordResponse,deleteRecordStatus);

@override
String toString() {
  return 'ProjectDeleteRecordPopupContentState(loadingButton: $loadingButton, deleteRecordResponse: $deleteRecordResponse, deleteRecordStatus: $deleteRecordStatus)';
}


}

/// @nodoc
abstract mixin class $ProjectDeleteRecordPopupContentStateCopyWith<$Res>  {
  factory $ProjectDeleteRecordPopupContentStateCopyWith(ProjectDeleteRecordPopupContentState value, $Res Function(ProjectDeleteRecordPopupContentState) _then) = _$ProjectDeleteRecordPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, DeleteRecordResponse? deleteRecordResponse, BooleanStatus deleteRecordStatus
});




}
/// @nodoc
class _$ProjectDeleteRecordPopupContentStateCopyWithImpl<$Res>
    implements $ProjectDeleteRecordPopupContentStateCopyWith<$Res> {
  _$ProjectDeleteRecordPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectDeleteRecordPopupContentState _self;
  final $Res Function(ProjectDeleteRecordPopupContentState) _then;

/// Create a copy of ProjectDeleteRecordPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? deleteRecordResponse = freezed,Object? deleteRecordStatus = null,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,deleteRecordResponse: freezed == deleteRecordResponse ? _self.deleteRecordResponse : deleteRecordResponse // ignore: cast_nullable_to_non_nullable
as DeleteRecordResponse?,deleteRecordStatus: null == deleteRecordStatus ? _self.deleteRecordStatus : deleteRecordStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectDeleteRecordPopupContentState].
extension ProjectDeleteRecordPopupContentStatePatterns on ProjectDeleteRecordPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  DeleteRecordResponse? deleteRecordResponse,  BooleanStatus deleteRecordStatus)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.deleteRecordResponse,_that.deleteRecordStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  DeleteRecordResponse? deleteRecordResponse,  BooleanStatus deleteRecordStatus)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.deleteRecordResponse,_that.deleteRecordStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  DeleteRecordResponse? deleteRecordResponse,  BooleanStatus deleteRecordStatus)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.deleteRecordResponse,_that.deleteRecordStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectDeleteRecordPopupContentState {
  const _Initial({this.loadingButton, this.deleteRecordResponse, this.deleteRecordStatus = BooleanStatus.initial});
  

@override final  bool? loadingButton;
@override final  DeleteRecordResponse? deleteRecordResponse;
@override@JsonKey() final  BooleanStatus deleteRecordStatus;

/// Create a copy of ProjectDeleteRecordPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.deleteRecordResponse, deleteRecordResponse) || other.deleteRecordResponse == deleteRecordResponse)&&(identical(other.deleteRecordStatus, deleteRecordStatus) || other.deleteRecordStatus == deleteRecordStatus));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,deleteRecordResponse,deleteRecordStatus);

@override
String toString() {
  return 'ProjectDeleteRecordPopupContentState.initial(loadingButton: $loadingButton, deleteRecordResponse: $deleteRecordResponse, deleteRecordStatus: $deleteRecordStatus)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectDeleteRecordPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, DeleteRecordResponse? deleteRecordResponse, BooleanStatus deleteRecordStatus
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectDeleteRecordPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? deleteRecordResponse = freezed,Object? deleteRecordStatus = null,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,deleteRecordResponse: freezed == deleteRecordResponse ? _self.deleteRecordResponse : deleteRecordResponse // ignore: cast_nullable_to_non_nullable
as DeleteRecordResponse?,deleteRecordStatus: null == deleteRecordStatus ? _self.deleteRecordStatus : deleteRecordStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,
  ));
}


}

// dart format on
