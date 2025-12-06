// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_employee_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateEmployeeRequest _$CreateEmployeeRequestFromJson(
  Map<String, dynamic> json,
) => CreateEmployeeRequest(
  name: json['name'] as String?,
  role: json['role'] as String?,
  userId: json['userId'] as String?,
);

Map<String, dynamic> _$CreateEmployeeRequestToJson(
  CreateEmployeeRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'role': instance.role,
  'userId': instance.userId,
};
