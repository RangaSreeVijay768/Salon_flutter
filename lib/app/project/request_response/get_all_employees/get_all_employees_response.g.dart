// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_employees_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllEmployeesResponse _$GetAllEmployeesResponseFromJson(
  Map<String, dynamic> json,
) => GetAllEmployeesResponse()
  ..message = json['message'] as String?
  ..employees = (json['employees'] as List<dynamic>?)
      ?.map((e) => Employees.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetAllEmployeesResponseToJson(
  GetAllEmployeesResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'employees': instance.employees?.map((e) => e.toJson()).toList(),
};
