// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProductRequest _$CreateProductRequestFromJson(
  Map<String, dynamic> json,
) => CreateProductRequest(
  userId: json['userId'] as String?,
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toDouble(),
  description: json['description'] as String?,
  stock: (json['stock'] as num?)?.toDouble(),
);

Map<String, dynamic> _$CreateProductRequestToJson(
  CreateProductRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  'stock': instance.stock,
  'description': instance.description,
  'userId': instance.userId,
};
