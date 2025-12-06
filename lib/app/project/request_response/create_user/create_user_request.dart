import 'package:json_annotation/json_annotation.dart';

part 'create_user_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateUserRequest {
  String? name;
  String? email;
  String? password;
  int? role;

  factory CreateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateUserRequestToJson(this);

  CreateUserRequest({this.name, this.role, this.email, this.password});
}
