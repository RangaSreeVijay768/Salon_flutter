import 'package:basic/app/project/models/user_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_users_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllUsersResponse extends UserModels{

  factory GetAllUsersResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllUsersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllUsersResponseToJson(this);

  GetAllUsersResponse();
}
