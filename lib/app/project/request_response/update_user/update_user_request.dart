import 'package:json_annotation/json_annotation.dart';

part 'update_user_request.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateUserRequest {
  String? id;
  String? name;
  String? email;
  String? password;
  int? role;

  factory UpdateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateUserRequestToJson(this);

  UpdateUserRequest({this.id, this.password, this.email, this.role, this.name});
}
