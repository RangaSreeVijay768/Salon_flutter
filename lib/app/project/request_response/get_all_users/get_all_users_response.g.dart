// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_users_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllUsersResponse _$GetAllUsersResponseFromJson(Map<String, dynamic> json) =>
    GetAllUsersResponse()
      ..message = json['message'] as String?
      ..users = (json['users'] as List<dynamic>?)
          ?.map((e) => Users.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetAllUsersResponseToJson(
  GetAllUsersResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'users': instance.users?.map((e) => e.toJson()).toList(),
};
