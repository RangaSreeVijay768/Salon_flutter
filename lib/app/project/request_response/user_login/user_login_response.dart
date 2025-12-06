import 'package:basic/app/project/models/user_account.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_login_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UserLoginResponse extends UserAccount{

  factory UserLoginResponse.fromJson(Map<String, dynamic> json) =>
      _$UserLoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserLoginResponseToJson(this);

  UserLoginResponse();
}
