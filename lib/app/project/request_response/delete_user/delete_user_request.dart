import 'package:json_annotation/json_annotation.dart';

part 'delete_user_request.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteUserRequest {
  String? id;

  factory DeleteUserRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteUserRequestToJson(this);

  DeleteUserRequest({this.id});
}
