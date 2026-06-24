// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_customer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCustomerRequest _$CreateCustomerRequestFromJson(
  Map<String, dynamic> json,
) => CreateCustomerRequest(
  name: json['name'] as String?,
  contact: json['contact'] as String?,
  userId: json['userId'] as String?,
  anniversaryDate: json['anniversaryDate'] == null
      ? null
      : DateTime.parse(json['anniversaryDate'] as String),
  birthDate: json['birthDate'] == null
      ? null
      : DateTime.parse(json['birthDate'] as String),
);

Map<String, dynamic> _$CreateCustomerRequestToJson(
  CreateCustomerRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'contact': instance.contact,
  'birthDate': instance.birthDate?.toIso8601String(),
  'anniversaryDate': instance.anniversaryDate?.toIso8601String(),
  'userId': instance.userId,
};
