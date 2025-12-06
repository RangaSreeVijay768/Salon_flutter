// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_service_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateServiceRequest _$CreateServiceRequestFromJson(
  Map<String, dynamic> json,
) => CreateServiceRequest(
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toInt(),
  userId: json['userId'] as String?,
);

Map<String, dynamic> _$CreateServiceRequestToJson(
  CreateServiceRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  'userId': instance.userId,
};
