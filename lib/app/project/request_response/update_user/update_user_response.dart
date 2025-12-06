import 'package:json_annotation/json_annotation.dart';

part 'update_user_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateUserResponse {

  factory UpdateUserResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateUserResponseToJson(this);

  UpdateUserResponse();
}
