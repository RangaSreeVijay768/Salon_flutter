// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServicesModels _$ServicesModelsFromJson(Map<String, dynamic> json) =>
    ServicesModels(
      message: json['message'] as String?,
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => Services.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServicesModelsToJson(ServicesModels instance) =>
    <String, dynamic>{
      'message': instance.message,
      'services': instance.services,
    };

Services _$ServicesFromJson(Map<String, dynamic> json) => Services(
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toInt(),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  createdBy: json['createdBy'] == null
      ? null
      : CreatedBy.fromJson(json['createdBy'] as Map<String, dynamic>),
  id: json['id'] as String?,
);

Map<String, dynamic> _$ServicesToJson(Services instance) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'createdBy': instance.createdBy,
  'id': instance.id,
};

CreatedBy _$CreatedByFromJson(Map<String, dynamic> json) => CreatedBy(
  name: json['name'] as String?,
  email: json['email'] as String?,
  role: json['role'],
  id: json['id'] as String?,
);

Map<String, dynamic> _$CreatedByToJson(CreatedBy instance) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'role': instance.role,
  'id': instance.id,
};
