// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductsModels _$ProductsModelsFromJson(Map<String, dynamic> json) =>
    ProductsModels(
      message: json['message'] as String?,
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => Products.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductsModelsToJson(ProductsModels instance) =>
    <String, dynamic>{
      'message': instance.message,
      'products': instance.products,
    };

Products _$ProductsFromJson(Map<String, dynamic> json) => Products(
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toDouble(),
  quantity: (json['quantity'] as num?)?.toDouble(),
  description: json['description'] as String?,
  createdBy: json['createdBy'] == null
      ? null
      : CreatedBy.fromJson(json['createdBy'] as Map<String, dynamic>),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  id: json['id'] as String?,
);

Map<String, dynamic> _$ProductsToJson(Products instance) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  'quantity': instance.quantity,
  'description': instance.description,
  'createdBy': instance.createdBy,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'id': instance.id,
};

CreatedBy _$CreatedByFromJson(Map<String, dynamic> json) => CreatedBy(
  name: json['name'] as String?,
  email: json['email'] as String?,
  role: (json['role'] as num?)?.toInt(),
  id: json['id'] as String?,
);

Map<String, dynamic> _$CreatedByToJson(CreatedBy instance) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'role': instance.role,
  'id': instance.id,
};
