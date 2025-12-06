import 'package:json_annotation/json_annotation.dart';

part 'update_employee_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateEmployeeResponse {

  factory UpdateEmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateEmployeeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateEmployeeResponseToJson(this);

  UpdateEmployeeResponse();
}
