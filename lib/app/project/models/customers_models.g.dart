// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customers_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomersModels _$CustomersModelsFromJson(Map<String, dynamic> json) =>
    CustomersModels(
      message: json['message'] as String?,
      customers: (json['customers'] as List<dynamic>?)
          ?.map((e) => Customers.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomersModelsToJson(CustomersModels instance) =>
    <String, dynamic>{
      'message': instance.message,
      'customers': instance.customers,
    };

Customers _$CustomersFromJson(Map<String, dynamic> json) => Customers(
  name: json['name'] as String?,
  contact: json['contact'] as String?,
  birthDate: json['birthDate'] == null
      ? null
      : DateTime.parse(json['birthDate'] as String),
  anniversaryDate: json['anniversaryDate'] == null
      ? null
      : DateTime.parse(json['anniversaryDate'] as String),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  createdBy: json['createdBy'] == null
      ? null
      : CreatedBy.fromJson(json['createdBy'] as Map<String, dynamic>),
  id: json['id'] as String?,
);

Map<String, dynamic> _$CustomersToJson(Customers instance) => <String, dynamic>{
  'name': instance.name,
  'contact': instance.contact,
  'birthDate': instance.birthDate?.toIso8601String(),
  'anniversaryDate': instance.anniversaryDate?.toIso8601String(),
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
