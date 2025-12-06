// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModels _$UserModelsFromJson(Map<String, dynamic> json) => UserModels(
  message: json['message'] as String?,
  users: (json['users'] as List<dynamic>?)
      ?.map((e) => Users.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserModelsToJson(UserModels instance) =>
    <String, dynamic>{'message': instance.message, 'users': instance.users};

Users _$UsersFromJson(Map<String, dynamic> json) => Users(
  name: json['name'] as String?,
  email: json['email'] as String?,
  password: json['password'] as String?,
  role: json['role'],
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  id: json['id'] as String?,
);

Map<String, dynamic> _$UsersToJson(Users instance) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'password': instance.password,
  'role': instance.role,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'id': instance.id,
};
