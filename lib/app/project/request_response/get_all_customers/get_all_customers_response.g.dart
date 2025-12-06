// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_customers_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllCustomersResponse _$GetAllCustomersResponseFromJson(
  Map<String, dynamic> json,
) => GetAllCustomersResponse()
  ..message = json['message'] as String?
  ..customers = (json['customers'] as List<dynamic>?)
      ?.map((e) => Customers.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetAllCustomersResponseToJson(
  GetAllCustomersResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'customers': instance.customers?.map((e) => e.toJson()).toList(),
};
