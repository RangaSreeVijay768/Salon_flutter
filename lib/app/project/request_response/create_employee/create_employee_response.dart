import 'package:json_annotation/json_annotation.dart';

part 'create_employee_response.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateEmployeeResponse {

  factory CreateEmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateEmployeeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CreateEmployeeResponseToJson(this);

  CreateEmployeeResponse();
}
