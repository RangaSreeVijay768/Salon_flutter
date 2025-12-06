// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_employee_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateEmployeeRequest _$UpdateEmployeeRequestFromJson(
  Map<String, dynamic> json,
) => UpdateEmployeeRequest(
  id: json['id'] as String?,
  name: json['name'] as String?,
  role: json['role'] as String?,
);

Map<String, dynamic> _$UpdateEmployeeRequestToJson(
  UpdateEmployeeRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'role': instance.role,
};
