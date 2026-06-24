// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_products_dropdown_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectProductsDropdownState {

 String? get productId; List<String?>? get productIds;
/// Create a copy of ProjectProductsDropdownState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectProductsDropdownStateCopyWith<ProjectProductsDropdownState> get copyWith => _$ProjectProductsDropdownStateCopyWithImpl<ProjectProductsDropdownState>(this as ProjectProductsDropdownState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectProductsDropdownState&&(identical(other.productId, productId) || other.productId == productId)&&const DeepCollectionEquality().equals(other.productIds, productIds));
}


@override
int get hashCode => Object.hash(runtimeType,productId,const DeepCollectionEquality().hash(productIds));

@override
String toString() {
  return 'ProjectProductsDropdownState(productId: $productId, productIds: $productIds)';
}


}

/// @nodoc
abstract mixin class $ProjectProductsDropdownStateCopyWith<$Res>  {
  factory $ProjectProductsDropdownStateCopyWith(ProjectProductsDropdownState value, $Res Function(ProjectProductsDropdownState) _then) = _$ProjectProductsDropdownStateCopyWithImpl;
@useResult
$Res call({
 String? productId, List<String?>? productIds
});




}
/// @nodoc
class _$ProjectProductsDropdownStateCopyWithImpl<$Res>
    implements $ProjectProductsDropdownStateCopyWith<$Res> {
  _$ProjectProductsDropdownStateCopyWithImpl(this._self, this._then);

  final ProjectProductsDropdownState _self;
  final $Res Function(ProjectProductsDropdownState) _then;

/// Create a copy of ProjectProductsDropdownState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = freezed,Object? productIds = freezed,}) {
  return _then(_self.copyWith(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productIds: freezed == productIds ? _self.productIds : productIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectProductsDropdownState].
extension ProjectProductsDropdownStatePatterns on ProjectProductsDropdownState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? productId,  List<String?>? productIds)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.productId,_that.productIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? productId,  List<String?>? productIds)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.productId,_that.productIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? productId,  List<String?>? productIds)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.productId,_that.productIds);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectProductsDropdownState {
  const _Initial({this.productId, final  List<String?>? productIds}): _productIds = productIds;
  

@override final  String? productId;
 final  List<String?>? _productIds;
@override List<String?>? get productIds {
  final value = _productIds;
  if (value == null) return null;
  if (_productIds is EqualUnmodifiableListView) return _productIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProjectProductsDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.productId, productId) || other.productId == productId)&&const DeepCollectionEquality().equals(other._productIds, _productIds));
}


@override
int get hashCode => Object.hash(runtimeType,productId,const DeepCollectionEquality().hash(_productIds));

@override
String toString() {
  return 'ProjectProductsDropdownState.initial(productId: $productId, productIds: $productIds)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectProductsDropdownStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String? productId, List<String?>? productIds
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectProductsDropdownState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = freezed,Object? productIds = freezed,}) {
  return _then(_Initial(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,productIds: freezed == productIds ? _self._productIds : productIds // ignore: cast_nullable_to_non_nullable
as List<String?>?,
  ));
}


}

// dart format on
