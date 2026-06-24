// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_update_product_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectUpdateProductPopupContentState {

 bool? get loadingButton; UpdateProductResponse? get updateProductResponse; BooleanStatus get updateProductStatus; String? get productName; double? get price; double? get quantity; String? get description;
/// Create a copy of ProjectUpdateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectUpdateProductPopupContentStateCopyWith<ProjectUpdateProductPopupContentState> get copyWith => _$ProjectUpdateProductPopupContentStateCopyWithImpl<ProjectUpdateProductPopupContentState>(this as ProjectUpdateProductPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectUpdateProductPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.updateProductResponse, updateProductResponse) || other.updateProductResponse == updateProductResponse)&&(identical(other.updateProductStatus, updateProductStatus) || other.updateProductStatus == updateProductStatus)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,updateProductResponse,updateProductStatus,productName,price,quantity,description);

@override
String toString() {
  return 'ProjectUpdateProductPopupContentState(loadingButton: $loadingButton, updateProductResponse: $updateProductResponse, updateProductStatus: $updateProductStatus, productName: $productName, price: $price, quantity: $quantity, description: $description)';
}


}

/// @nodoc
abstract mixin class $ProjectUpdateProductPopupContentStateCopyWith<$Res>  {
  factory $ProjectUpdateProductPopupContentStateCopyWith(ProjectUpdateProductPopupContentState value, $Res Function(ProjectUpdateProductPopupContentState) _then) = _$ProjectUpdateProductPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, UpdateProductResponse? updateProductResponse, BooleanStatus updateProductStatus, String? productName, double? price, double? quantity, String? description
});




}
/// @nodoc
class _$ProjectUpdateProductPopupContentStateCopyWithImpl<$Res>
    implements $ProjectUpdateProductPopupContentStateCopyWith<$Res> {
  _$ProjectUpdateProductPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectUpdateProductPopupContentState _self;
  final $Res Function(ProjectUpdateProductPopupContentState) _then;

/// Create a copy of ProjectUpdateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? updateProductResponse = freezed,Object? updateProductStatus = null,Object? productName = freezed,Object? price = freezed,Object? quantity = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,updateProductResponse: freezed == updateProductResponse ? _self.updateProductResponse : updateProductResponse // ignore: cast_nullable_to_non_nullable
as UpdateProductResponse?,updateProductStatus: null == updateProductStatus ? _self.updateProductStatus : updateProductStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectUpdateProductPopupContentState].
extension ProjectUpdateProductPopupContentStatePatterns on ProjectUpdateProductPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  UpdateProductResponse? updateProductResponse,  BooleanStatus updateProductStatus,  String? productName,  double? price,  double? quantity,  String? description)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.updateProductResponse,_that.updateProductStatus,_that.productName,_that.price,_that.quantity,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  UpdateProductResponse? updateProductResponse,  BooleanStatus updateProductStatus,  String? productName,  double? price,  double? quantity,  String? description)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.updateProductResponse,_that.updateProductStatus,_that.productName,_that.price,_that.quantity,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  UpdateProductResponse? updateProductResponse,  BooleanStatus updateProductStatus,  String? productName,  double? price,  double? quantity,  String? description)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.updateProductResponse,_that.updateProductStatus,_that.productName,_that.price,_that.quantity,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectUpdateProductPopupContentState {
  const _Initial({this.loadingButton, this.updateProductResponse, this.updateProductStatus = BooleanStatus.initial, this.productName, this.price, this.quantity, this.description});
  

@override final  bool? loadingButton;
@override final  UpdateProductResponse? updateProductResponse;
@override@JsonKey() final  BooleanStatus updateProductStatus;
@override final  String? productName;
@override final  double? price;
@override final  double? quantity;
@override final  String? description;

/// Create a copy of ProjectUpdateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.updateProductResponse, updateProductResponse) || other.updateProductResponse == updateProductResponse)&&(identical(other.updateProductStatus, updateProductStatus) || other.updateProductStatus == updateProductStatus)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,updateProductResponse,updateProductStatus,productName,price,quantity,description);

@override
String toString() {
  return 'ProjectUpdateProductPopupContentState.initial(loadingButton: $loadingButton, updateProductResponse: $updateProductResponse, updateProductStatus: $updateProductStatus, productName: $productName, price: $price, quantity: $quantity, description: $description)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectUpdateProductPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, UpdateProductResponse? updateProductResponse, BooleanStatus updateProductStatus, String? productName, double? price, double? quantity, String? description
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectUpdateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? updateProductResponse = freezed,Object? updateProductStatus = null,Object? productName = freezed,Object? price = freezed,Object? quantity = freezed,Object? description = freezed,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,updateProductResponse: freezed == updateProductResponse ? _self.updateProductResponse : updateProductResponse // ignore: cast_nullable_to_non_nullable
as UpdateProductResponse?,updateProductStatus: null == updateProductStatus ? _self.updateProductStatus : updateProductStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
