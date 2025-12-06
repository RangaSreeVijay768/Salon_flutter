// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employees_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeesModels _$EmployeesModelsFromJson(Map<String, dynamic> json) =>
    EmployeesModels(
      message: json['message'] as String?,
      employees: (json['employees'] as List<dynamic>?)
          ?.map((e) => Employees.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EmployeesModelsToJson(EmployeesModels instance) =>
    <String, dynamic>{
      'message': instance.message,
      'employees': instance.employees,
    };

Employees _$EmployeesFromJson(Map<String, dynamic> json) => Employees(
  name: json['name'] as String?,
  role: json['role'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  createdBy: json['createdBy'] == null
      ? null
      : CreatedBy.fromJson(json['createdBy'] as Map<String, dynamic>),
  id: json['id'] as String?,
);

Map<String, dynamic> _$EmployeesToJson(Employees instance) => <String, dynamic>{
  'name': instance.name,
  'role': instance.role,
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
