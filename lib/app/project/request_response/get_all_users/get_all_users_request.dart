import 'package:basic/app/project/models/user_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_users_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllUsersRequest{

  factory GetAllUsersRequest.fromJson(Map<String, dynamic> json) =>
      _$GetAllUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllUsersRequestToJson(this);

  GetAllUsersRequest();
}
