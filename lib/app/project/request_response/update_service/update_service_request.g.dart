// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_service_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateServiceRequest _$UpdateServiceRequestFromJson(
  Map<String, dynamic> json,
) => UpdateServiceRequest(
  id: json['id'] as String?,
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toInt(),
);

Map<String, dynamic> _$UpdateServiceRequestToJson(
  UpdateServiceRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
};
