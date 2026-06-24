// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_products_screen_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectProductsScreenState {

 ProjectGetAllProductsState? get projectGetAllProductsState; String? get searchText;
/// Create a copy of ProjectProductsScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectProductsScreenStateCopyWith<ProjectProductsScreenState> get copyWith => _$ProjectProductsScreenStateCopyWithImpl<ProjectProductsScreenState>(this as ProjectProductsScreenState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectProductsScreenState&&(identical(other.projectGetAllProductsState, projectGetAllProductsState) || other.projectGetAllProductsState == projectGetAllProductsState)&&(identical(other.searchText, searchText) || other.searchText == searchText));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllProductsState,searchText);

@override
String toString() {
  return 'ProjectProductsScreenState(projectGetAllProductsState: $projectGetAllProductsState, searchText: $searchText)';
}


}

/// @nodoc
abstract mixin class $ProjectProductsScreenStateCopyWith<$Res>  {
  factory $ProjectProductsScreenStateCopyWith(ProjectProductsScreenState value, $Res Function(ProjectProductsScreenState) _then) = _$ProjectProductsScreenStateCopyWithImpl;
@useResult
$Res call({
 ProjectGetAllProductsState? projectGetAllProductsState, String? searchText
});


$ProjectGetAllProductsStateCopyWith<$Res>? get projectGetAllProductsState;

}
/// @nodoc
class _$ProjectProductsScreenStateCopyWithImpl<$Res>
    implements $ProjectProductsScreenStateCopyWith<$Res> {
  _$ProjectProductsScreenStateCopyWithImpl(this._self, this._then);

  final ProjectProductsScreenState _self;
  final $Res Function(ProjectProductsScreenState) _then;

/// Create a copy of ProjectProductsScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectGetAllProductsState = freezed,Object? searchText = freezed,}) {
  return _then(_self.copyWith(
projectGetAllProductsState: freezed == projectGetAllProductsState ? _self.projectGetAllProductsState : projectGetAllProductsState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllProductsState?,searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ProjectProductsScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllProductsStateCopyWith<$Res>? get projectGetAllProductsState {
    if (_self.projectGetAllProductsState == null) {
    return null;
  }

  return $ProjectGetAllProductsStateCopyWith<$Res>(_self.projectGetAllProductsState!, (value) {
    return _then(_self.copyWith(projectGetAllProductsState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectProductsScreenState].
extension ProjectProductsScreenStatePatterns on ProjectProductsScreenState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProjectGetAllProductsState? projectGetAllProductsState,  String? searchText)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllProductsState,_that.searchText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProjectGetAllProductsState? projectGetAllProductsState,  String? searchText)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.projectGetAllProductsState,_that.searchText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProjectGetAllProductsState? projectGetAllProductsState,  String? searchText)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.projectGetAllProductsState,_that.searchText);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectProductsScreenState {
  const _Initial({this.projectGetAllProductsState, this.searchText});
  

@override final  ProjectGetAllProductsState? projectGetAllProductsState;
@override final  String? searchText;

/// Create a copy of ProjectProductsScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.projectGetAllProductsState, projectGetAllProductsState) || other.projectGetAllProductsState == projectGetAllProductsState)&&(identical(other.searchText, searchText) || other.searchText == searchText));
}


@override
int get hashCode => Object.hash(runtimeType,projectGetAllProductsState,searchText);

@override
String toString() {
  return 'ProjectProductsScreenState.initial(projectGetAllProductsState: $projectGetAllProductsState, searchText: $searchText)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectProductsScreenStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 ProjectGetAllProductsState? projectGetAllProductsState, String? searchText
});


@override $ProjectGetAllProductsStateCopyWith<$Res>? get projectGetAllProductsState;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectProductsScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectGetAllProductsState = freezed,Object? searchText = freezed,}) {
  return _then(_Initial(
projectGetAllProductsState: freezed == projectGetAllProductsState ? _self.projectGetAllProductsState : projectGetAllProductsState // ignore: cast_nullable_to_non_nullable
as ProjectGetAllProductsState?,searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ProjectProductsScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectGetAllProductsStateCopyWith<$Res>? get projectGetAllProductsState {
    if (_self.projectGetAllProductsState == null) {
    return null;
  }

  return $ProjectGetAllProductsStateCopyWith<$Res>(_self.projectGetAllProductsState!, (value) {
    return _then(_self.copyWith(projectGetAllProductsState: value));
  });
}
}

// dart format on
