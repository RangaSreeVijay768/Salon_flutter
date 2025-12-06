import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_models.g.dart';

@JsonSerializable()
class UserModels {
  String? message;
  List<Users>? users;

  UserModels({this.message, this.users});

    factory UserModels.fromJson(Map<String, dynamic> json) =>
          _$UserModelsFromJson(json);

      Map<String, dynamic> toJson() => _$UserModelsToJson(this);

}

@JsonSerializable()
class Users {
  String? name;
  String? email;
  String? password;
  dynamic role;
  String? createdAt;
  String? updatedAt;
  String? id;

  Users(
      {this.name,
        this.email,
        this.password,
        this.role,
        this.createdAt,
        this.updatedAt,
        this.id});

    factory Users.fromJson(Map<String, dynamic> json) =>
          _$UsersFromJson(json);

      Map<String, dynamic> toJson() => _$UsersToJson(this);

}
