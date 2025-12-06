// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_services_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllServicesResponse _$GetAllServicesResponseFromJson(
  Map<String, dynamic> json,
) => GetAllServicesResponse()
  ..message = json['message'] as String?
  ..services = (json['services'] as List<dynamic>?)
      ?.map((e) => Services.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetAllServicesResponseToJson(
  GetAllServicesResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'services': instance.services?.map((e) => e.toJson()).toList(),
};
