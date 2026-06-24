// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_create_product_popup_content_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectCreateProductPopupContentState {

 bool? get loadingButton; CreateProductResponse? get createProductResponse; BooleanStatus get createProductStatus; String? get productName; double? get price; double? get stock; String? get description;
/// Create a copy of ProjectCreateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCreateProductPopupContentStateCopyWith<ProjectCreateProductPopupContentState> get copyWith => _$ProjectCreateProductPopupContentStateCopyWithImpl<ProjectCreateProductPopupContentState>(this as ProjectCreateProductPopupContentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCreateProductPopupContentState&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.createProductResponse, createProductResponse) || other.createProductResponse == createProductResponse)&&(identical(other.createProductStatus, createProductStatus) || other.createProductStatus == createProductStatus)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.price, price) || other.price == price)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,createProductResponse,createProductStatus,productName,price,stock,description);

@override
String toString() {
  return 'ProjectCreateProductPopupContentState(loadingButton: $loadingButton, createProductResponse: $createProductResponse, createProductStatus: $createProductStatus, productName: $productName, price: $price, stock: $stock, description: $description)';
}


}

/// @nodoc
abstract mixin class $ProjectCreateProductPopupContentStateCopyWith<$Res>  {
  factory $ProjectCreateProductPopupContentStateCopyWith(ProjectCreateProductPopupContentState value, $Res Function(ProjectCreateProductPopupContentState) _then) = _$ProjectCreateProductPopupContentStateCopyWithImpl;
@useResult
$Res call({
 bool? loadingButton, CreateProductResponse? createProductResponse, BooleanStatus createProductStatus, String? productName, double? price, double? stock, String? description
});




}
/// @nodoc
class _$ProjectCreateProductPopupContentStateCopyWithImpl<$Res>
    implements $ProjectCreateProductPopupContentStateCopyWith<$Res> {
  _$ProjectCreateProductPopupContentStateCopyWithImpl(this._self, this._then);

  final ProjectCreateProductPopupContentState _self;
  final $Res Function(ProjectCreateProductPopupContentState) _then;

/// Create a copy of ProjectCreateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingButton = freezed,Object? createProductResponse = freezed,Object? createProductStatus = null,Object? productName = freezed,Object? price = freezed,Object? stock = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,createProductResponse: freezed == createProductResponse ? _self.createProductResponse : createProductResponse // ignore: cast_nullable_to_non_nullable
as CreateProductResponse?,createProductStatus: null == createProductStatus ? _self.createProductStatus : createProductStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,stock: freezed == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectCreateProductPopupContentState].
extension ProjectCreateProductPopupContentStatePatterns on ProjectCreateProductPopupContentState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadingButton,  CreateProductResponse? createProductResponse,  BooleanStatus createProductStatus,  String? productName,  double? price,  double? stock,  String? description)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.createProductResponse,_that.createProductStatus,_that.productName,_that.price,_that.stock,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadingButton,  CreateProductResponse? createProductResponse,  BooleanStatus createProductStatus,  String? productName,  double? price,  double? stock,  String? description)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadingButton,_that.createProductResponse,_that.createProductStatus,_that.productName,_that.price,_that.stock,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadingButton,  CreateProductResponse? createProductResponse,  BooleanStatus createProductStatus,  String? productName,  double? price,  double? stock,  String? description)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadingButton,_that.createProductResponse,_that.createProductStatus,_that.productName,_that.price,_that.stock,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProjectCreateProductPopupContentState {
  const _Initial({this.loadingButton, this.createProductResponse, this.createProductStatus = BooleanStatus.initial, this.productName, this.price, this.stock, this.description});
  

@override final  bool? loadingButton;
@override final  CreateProductResponse? createProductResponse;
@override@JsonKey() final  BooleanStatus createProductStatus;
@override final  String? productName;
@override final  double? price;
@override final  double? stock;
@override final  String? description;

/// Create a copy of ProjectCreateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadingButton, loadingButton) || other.loadingButton == loadingButton)&&(identical(other.createProductResponse, createProductResponse) || other.createProductResponse == createProductResponse)&&(identical(other.createProductStatus, createProductStatus) || other.createProductStatus == createProductStatus)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.price, price) || other.price == price)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,loadingButton,createProductResponse,createProductStatus,productName,price,stock,description);

@override
String toString() {
  return 'ProjectCreateProductPopupContentState.initial(loadingButton: $loadingButton, createProductResponse: $createProductResponse, createProductStatus: $createProductStatus, productName: $productName, price: $price, stock: $stock, description: $description)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ProjectCreateProductPopupContentStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool? loadingButton, CreateProductResponse? createProductResponse, BooleanStatus createProductStatus, String? productName, double? price, double? stock, String? description
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ProjectCreateProductPopupContentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingButton = freezed,Object? createProductResponse = freezed,Object? createProductStatus = null,Object? productName = freezed,Object? price = freezed,Object? stock = freezed,Object? description = freezed,}) {
  return _then(_Initial(
loadingButton: freezed == loadingButton ? _self.loadingButton : loadingButton // ignore: cast_nullable_to_non_nullable
as bool?,createProductResponse: freezed == createProductResponse ? _self.createProductResponse : createProductResponse // ignore: cast_nullable_to_non_nullable
as CreateProductResponse?,createProductStatus: null == createProductStatus ? _self.createProductStatus : createProductStatus // ignore: cast_nullable_to_non_nullable
as BooleanStatus,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,stock: freezed == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
